import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/region/region_service.dart';
import '../../../../core/security/device_session_service.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../core/security/pin_service.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../core/utils/toast_info.dart';
import '../../../../service_locator.dart';
import '../../../../shared/configs/route_config.dart';
import '../../../../shared/configs/toast_type_parsing.dart';
import '../../../auth/domain/usecases/sign_out_use_case.dart';
import '../../../product/presentation/cubit/my_products/my_products_cubit.dart';
import '../../../security/pin_lock_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../shared/extensions/bottom_navigation_item_parsing.dart';
import '../../../../shared/widgets/box_shadow/box_shadows.dart';
import '../../../product/presentation/cubit/product_category/product_category_cubit.dart';
import '../../../product/presentation/cubit/product_locations/product_locations_cubit.dart';
import '../../../setting/presentation/cubit/profile/profile_cubit.dart';
import '../cubit/bottom_navigation/bottom_navigation_cubit.dart';
import '../widgets/bottom_navigation_item_widget.dart';

class MainPageParams {
  final BottomNavigationItem? bottomNavigation;

  const MainPageParams({
    this.bottomNavigation,
  });
}

class MainPage extends StatefulWidget {
  final MainPageParams? params;

  const MainPage({
    super.key,
    this.params,
  });

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> with WidgetsBindingObserver {
  bool _lockShown = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);
    _init();
    _initSecurity();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    sl<DeviceSessionService>().stopWatching();

    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final pin = sl<PinService>();
    if (state == AppLifecycleState.paused) {
      pin.pausedAt = DateTime.now();
    } else if (state == AppLifecycleState.resumed) {
      _showPinIfNeeded();
      pin.pausedAt = null;
    }
  }

  void _initSecurity() {
    // satu perangkat aktif: keluar bila akun dipakai di HP lain
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      sl<DeviceSessionService>().watch(
        userDocument: FirebaseFirestore.instance.collection('users').doc(uid),
        onKicked: () => _forceSignOut(DeviceSessionService.anotherDeviceMessage),
      );
    }

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _showPinIfNeeded();
      await _askRegionIfNeeded();
    });
  }

  /// Sekali saja: ajak pengguna mengisi wilayah (kecamatan) dari GPS.
  Future<void> _askRegionIfNeeded() async {
    final service = sl<RegionService>();
    if (!await service.shouldPrompt()) {
      // sudah pernah ditanya: perbarui otomatis bila izin lokasi ada
      await service.autoRefresh();
      return;
    }
    if (!mounted) return;
    await service.markPrompted();
    if (!mounted) return;
    final l = context.locale;
    final allow = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.place_outlined),
        title: Text(l.regionPromptTitle),
        content: Text(l.regionPromptBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l.later),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l.allow),
          ),
        ],
      ),
    );
    if (allow == true) {
      final result = await service.detectAndSave();
      if (!mounted) return;
      sl<ToastInfo>().showToast(
        type: result == RegionDetectResult.saved
            ? ToastType.success
            : ToastType.warning,
        message: result == RegionDetectResult.saved
            ? l.regionSaved
            : l.regionSetLater,
      );
    }
  }

  Future<void> _showPinIfNeeded() async {
    if (_lockShown || !mounted || !sl<PinService>().needsUnlock) {
      return;
    }
    _lockShown = true;
    await Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => PinLockPage(
          mode: PinMode.unlock,
          onForgot: () => _forceSignOut(null),
        ),
      ),
    );
    _lockShown = false;
  }

  /// Keluar paksa: dipakai saat lupa PIN atau akun aktif di perangkat lain.
  Future<void> _forceSignOut(String? message) async {
    sl<DeviceSessionService>().stopWatching();
    await sl<PinService>().clear();
    try {
      await sl<SignOutUseCase>().call(NoParams());
    } catch (_) {}
    if (!mounted) return;
    if (message != null) {
      sl<ToastInfo>().showToast(type: ToastType.warning, message: message);
    }
    final navigator = Navigator.of(context, rootNavigator: true);
    while (navigator.canPop()) {
      navigator.pop();
    }
    BlocProvider.of<ProfileCubit>(context).init();
    BlocProvider.of<MyProductsCubit>(context).init();
    context.goNamed(RouteConfig.splash.name);
  }

  void _init() {
    // init bottom navigation
    if (widget.params?.bottomNavigation != null) {
      BlocProvider.of<BottomNavigationCubit>(context).init(
        selectedItem: widget.params?.bottomNavigation,
      );
    }

    final profileState = BlocProvider.of<ProfileCubit>(context).state;
    if (profileState is! ProfileLoaded) {
      // if profile state is not loaded, get profile
      _onGetProfile();
    }

    final productCategoriesState =
        BlocProvider.of<ProductCategoryCubit>(context).state;
    if (productCategoriesState is! ProductCategoryLoaded) {
      // if product categories state is not loaded, get categories
      _onGetCategories();
    }

    final productLocationsState =
        BlocProvider.of<ProductLocationsCubit>(context).state;
    if (productLocationsState is! ProductLocationsLoaded) {
      // if product locations state is not loaded, get locations
      _onGetLocations();
    }
  }

  Future<void> _onGetCategories() async {
    // get product categories
    BlocProvider.of<ProductCategoryCubit>(context).getCategories();
  }

  Future<void> _onGetLocations() async {
    // get product locations
    BlocProvider.of<ProductLocationsCubit>(context).getLocations();
  }

  Future<void> _onGetProfile() async {
    await BlocProvider.of<ProfileCubit>(context).getProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<BottomNavigationCubit, BottomNavigationState>(
        builder: (context, state) {
          return Column(
            children: [
              Expanded(
                child: state.currentItem.bodyWidget,
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12),
                  ),
                  boxShadow: [
                    BoxShadows.defaultShadow,
                  ],
                ),
                child: Row(
                  children: BottomNavigationItem.values.map((item) {
                    return BottomNavigationItemWidget(
                      item: item,
                      isActive: item == state.currentItem,
                      onTap: (selectedItem) {
                        if (selectedItem == BottomNavigationItem.scan) {
                          // go to scan page
                          context.goNamed(RouteConfig.scanProduct.name);

                          // DEV: FOR GO TO ADD PRODUCT PAGE
                          // context.goNamed(
                          //   RouteConfig.addProduct.name,
                          //   extra: {
                          //     'params': const AddProductPageParams(
                          //       product: ProductModel(
                          //         barcode: "1213432564",
                          //       ),
                          //       addProductType: AddProductType.submitNew,
                          //     ),
                          //   },
                          // );
                        } else {
                          BlocProvider.of<BottomNavigationCubit>(context)
                              .onChanged(selectedItem);
                        }
                      },
                    );
                  }).toList(),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
