import 'package:cloud_functions/cloud_functions.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/usecases/usecase.dart';
import '../../../region/region_page.dart';
import '../../../../core/utils/toast_info.dart';
import '../../../../service_locator.dart';
import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/route_config.dart';
import '../../../../shared/configs/size_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/configs/toast_type_parsing.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/object_parsing.dart';
import '../../../../shared/extensions/string_parsing.dart';
import '../../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../../../../shared/widgets/dialogs/confirmation_dialog_widget.dart';
import '../../../../shared/widgets/dialogs/error_dialog_widget.dart';
import '../../../auth/domain/usecases/sign_out_use_case.dart';
import '../../../main/presentation/cubit/bottom_navigation/bottom_navigation_cubit.dart';
import '../../../notification/presentation/cubit/notifications/notifications_cubit.dart';
import '../../../product/presentation/cubit/my_products/my_products_cubit.dart';
import '../../../product/presentation/cubit/submitted_new_products/submitted_new_products_cubit.dart';
import '../cubit/profile/profile_cubit.dart';
import '../widgets/profile_loading_widget.dart';
import '../widgets/setting_item_widget.dart';
import 'notification_settings_page.dart';
import '../../../security/security_settings_page.dart';
import '../../../../core/security/device_session_service.dart';
import '../../../../core/security/pin_service.dart';
import '../../../document/presentation/documents_page.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  void initState() {
    super.initState();
    _init();
  }

  void _init() {
    // get profile
    final profileState = BlocProvider.of<ProfileCubit>(context).state;
    if (profileState is! ProfileLoaded) {
      // if profile state is not loaded, get profile
      _onGetProfile();
    }
  }

  Future<void> _onGetProfile() async {
    await BlocProvider.of<ProfileCubit>(context).getProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget.defaultAppBar(
        context: context,
        title: context.locale.settings,
        actions: [
          IconButton(
            onPressed: _onSignOut,
            icon: const Icon(
              Icons.logout_outlined,
              color: ColorConfig.redError,
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.horizontalPadding,
              ),
              child: BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, state) {
                  if (state is ProfileLoaded) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          state.user.name?.toCapitalize() ?? '',
                          style: TextStyleConfig.title2,
                        ),
                        const SizedBox(
                          height: 3,
                        ),
                        Text(
                          state.user.email ?? '',
                          style: TextStyleConfig.description5.copyWith(
                            color: ColorConfig.textGrey3,
                          ),
                        ),
                      ],
                    );
                  } else if (state is ProfileError) {}

                  return const ProfileLoadingWidget();
                },
              ),
            ),
            const SizedBox(
              height: 14,
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.horizontalPadding,
              ),
              child: const Divider(
                height: 0,
              ),
            ),
            SettingItemWidget(
              label: context.locale.accountSecurity,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const SecuritySettingsPage(),
                ),
              ),
            ),
            SettingItemWidget(
              label: context.locale.documents,
              onTap: _onDocuments,
            ),
            SettingItemWidget(
              label: context.locale.region,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const RegionPage()),
              ),
            ),
            SettingItemWidget(
              label: context.locale.productLocations,
              onTap: _onProductLocations,
            ),
            SettingItemWidget(
              label: context.locale.notifications,
              onTap: _onNotifications,
            ),
            SettingItemWidget(
              label: context.locale.displays,
              onTap: _onDisplays,
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.horizontalPadding,
              ),
              child: const Divider(
                height: 0,
              ),
            ),
            SettingItemWidget(
              iconData: Icons.menu_book_outlined,
              label: context.locale.userGuide,
              onTap: _onUserGuide,
              isHideArrowIcon: true,
            ),
            SettingItemWidget(
              iconData: Icons.public,
              label: context.locale.privacyPolicy,
              onTap: () => _openWeb(_privacyUrl),
              isHideArrowIcon: true,
            ),
            SettingItemWidget(
              iconData: Icons.description_outlined,
              label: context.locale.termsOfService,
              onTap: () => _openWeb(_termsUrl),
              isHideArrowIcon: true,
            ),
            SettingItemWidget(
              iconData: Icons.delete_forever_outlined,
              label: context.locale.deleteAccount,
              onTap: _onDeleteAccount,
              isHideArrowIcon: true,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onSignOut() async {
    try {
      // show dialog confirmation
      final isConfirm = await context.showDialog<bool?>(
        child: ConfirmationDialogWidget(
          title: '${context.locale.areYouSureWantLogout}?',
          description: "${context.locale.youWillLogoutFromThisAccount}.",
          onClose: () {
            Navigator.of(context).pop(false);
          },
          onConfirm: () {
            Navigator.of(context).pop(true);
          },
        ),
      );

      if (isConfirm != true) {
        return;
      }

      // show full screen loading
      context.showFullScreenLoading();

      // logout (PIN di HP ini ikut dihapus)
      sl<DeviceSessionService>().stopWatching();
      await sl<PinService>().clear();
      await sl<SignOutUseCase>().call(NoParams());

      // show success toast
      sl<ToastInfo>().showToast(
        type: ToastType.success,
        message: context.locale.success(context.locale.logout),
      );

      // init state
      BlocProvider.of<ProfileCubit>(context).init();
      BlocProvider.of<BottomNavigationCubit>(context).init();
      BlocProvider.of<MyProductsCubit>(context).init();
      BlocProvider.of<SubmittedNewProductsCubit>(context).init();
      BlocProvider.of<NotificationsCubit>(context).init();

      // navigate to splash page
      context.goNamed(RouteConfig.splash.name);
    } catch (error) {
      context.showDialog(
        child: ErrorDialogWidget(
          title: context.locale.failed(context.locale.logout),
          description: error.message,
        ),
      );
    } finally {
      // hide full screen loading
      context.hideFullScreenLoading;
    }
  }

  void _onProductLocations() {
    context.goNamed(RouteConfig.productLocationSetting.name);
  }

  void _onDocuments() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const DocumentsPage(),
      ),
    );
  }

  void _onNotifications() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const NotificationSettingsPage(),
      ),
    );
  }

  void _onDisplays() {
    context.goNamed(RouteConfig.displaySettings.name);
  }

  /// Panduan pengguna (HTML + unduhan PDF) di Firebase Hosting.
  static const _userGuideUrl = 'https://expiring-products.web.app/panduan/';

  Future<void> _onUserGuide() async {
    final opened = await launchUrl(
      Uri.parse(_userGuideUrl),
      mode: LaunchMode.externalApplication,
    );
    if (!opened && mounted) {
      sl<ToastInfo>().showToast(
        type: ToastType.error,
        message: context.locale.userGuideOpenFailed,
      );
    }
  }

  bool get _isEnglish =>
      Localizations.localeOf(context).languageCode == 'en';
  String get _privacyUrl => _isEnglish
      ? 'https://neverexpiredapp.com/en/privacy'
      : 'https://neverexpiredapp.com/privasi';
  String get _termsUrl => _isEnglish
      ? 'https://neverexpiredapp.com/en/terms'
      : 'https://neverexpiredapp.com/syarat';

  Future<void> _openWeb(String url) async {
    final opened = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
    if (!opened && mounted) {
      sl<ToastInfo>().showToast(
        type: ToastType.error,
        message: context.locale.userGuideOpenFailed,
      );
    }
  }

  /// Hapus akun permanen (wajib Google Play). Penghapusan dikerjakan
  /// server (fungsi deleteMyAccount): data Firestore + akun login.
  Future<void> _onDeleteAccount() async {
    final controller = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.locale.deleteAccountTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.locale.deleteAccountDesc),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              autofocus: true,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'HAPUS',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(context.locale.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              final text = controller.text.trim().toUpperCase();
              Navigator.of(dialogContext)
                  .pop(text == 'HAPUS' || text == 'DELETE');
            },
            child: Text(context.locale.deleteAccount),
          ),
        ],
      ),
    );
    controller.dispose();
    if (confirmed != true || !mounted) return;

    context.showFullScreenLoading();
    try {
      await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('deleteMyAccount')
          .call();

      sl<DeviceSessionService>().stopWatching();
      await sl<PinService>().clear();
      try {
        await sl<SignOutUseCase>().call(NoParams());
      } catch (_) {
        // akun login sudah terhapus di server
      }
      if (!mounted) return;
      sl<ToastInfo>().showToast(
        type: ToastType.success,
        message: context.locale.deleteAccountDone,
      );
      BlocProvider.of<ProfileCubit>(context).init();
      BlocProvider.of<BottomNavigationCubit>(context).init();
      BlocProvider.of<MyProductsCubit>(context).init();
      BlocProvider.of<SubmittedNewProductsCubit>(context).init();
      BlocProvider.of<NotificationsCubit>(context).init();
      context.goNamed(RouteConfig.splash.name);
    } on FirebaseFunctionsException catch (error) {
      if (!mounted) return;
      context.showDialog(
        child: ErrorDialogWidget(
          title: context.locale.failed(context.locale.deleteAccount),
          description: error.message ?? error.code,
        ),
      );
    } catch (error) {
      if (!mounted) return;
      context.showDialog(
        child: ErrorDialogWidget(
          title: context.locale.failed(context.locale.deleteAccount),
          description: error.message,
        ),
      );
    } finally {
      if (mounted) context.hideFullScreenLoading;
    }
  }
}
