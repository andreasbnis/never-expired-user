import 'dart:io';
import 'dart:ui' as ui;

import 'package:barcode_widget/barcode_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/utils/toast_info.dart';
import '../../service_locator.dart';
import '../../shared/configs/route_config.dart';
import '../../shared/configs/size_config.dart';
import '../../shared/configs/toast_type_parsing.dart';
import '../../shared/extensions/context_parsing.dart';
import '../../shared/extensions/object_parsing.dart';
import '../../shared/widgets/app_bars/app_bar_widget.dart';
import '../../shared/widgets/buttons/normal_text_button_widget.dart';
import '../product/data/models/product_model.dart';
import '../../shared/extensions/add_product_type_parsing.dart';
import '../product/presentation/pages/add_product/add_product_page.dart';
import 'temp_barcode_repository.dart';

const _muted = Color(0xFF5B635F);
const _background = Color(0xFFF5F6F4);

/// Daftar barcode sementara milik UMKM + buat baru, bagikan/cetak,
/// dan daftarkan produknya.
class TempBarcodePage extends StatefulWidget {
  const TempBarcodePage({super.key});

  @override
  State<TempBarcodePage> createState() => _TempBarcodePageState();
}

class _TempBarcodePageState extends State<TempBarcodePage> {
  List<TempBarcode>? _codes;
  bool _creating = false;
  final Map<String, GlobalKey> _keys = {};

  @override
  void initState() {
    super.initState();

    _load();
  }

  Future<void> _load() async {
    try {
      final codes = await sl<TempBarcodeRepository>().getAll();
      if (!mounted) return;
      setState(() => _codes = codes);
    } catch (error) {
      if (!mounted) return;
      setState(() => _codes = []);
      sl<ToastInfo>().showToast(type: ToastType.error, message: error.message);
    }
  }

  Future<void> _create() async {
    setState(() => _creating = true);
    try {
      await sl<TempBarcodeRepository>().create();
      await _load();
    } catch (error) {
      if (mounted) {
        sl<ToastInfo>().showToast(
          type: ToastType.error,
          message: error.message,
        );
      }
    } finally {
      if (mounted) setState(() => _creating = false);
    }
  }

  Future<void> _share(String code) async {
    try {
      final boundary = _keys[code]?.currentContext?.findRenderObject()
          as RenderRepaintBoundary?;
      if (boundary == null) return;
      final image = await boundary.toImage(pixelRatio: 4);
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      if (bytes == null) return;
      final directory = await getTemporaryDirectory();
      final file = File('${directory.path}/barcode-$code.png');
      await file.writeAsBytes(bytes.buffer.asUint8List(), flush: true);
      await Share.shareXFiles(
        [XFile(file.path, mimeType: 'image/png')],
        subject: code,
      );
    } catch (error) {
      sl<ToastInfo>().showToast(type: ToastType.error, message: error.message);
    }
  }

  Future<void> _register(String code) async {
    // satu kode hanya untuk satu produk
    final usedBy = await sl<TempBarcodeRepository>().findProductName(code);
    if (!mounted) return;
    if (usedBy != null) {
      sl<ToastInfo>().showToast(
        type: ToastType.warning,
        message: '${context.locale.tempBarcodeUsed}: $usedBy',
      );
      _load();
      return;
    }

    context.goNamed(
      RouteConfig.addProduct.name,
      extra: {
        'params': AddProductPageParams(
          product: ProductModel(barcode: code),
          addProductType: AddProductType.submitNew,
        ),
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final codes = _codes;

    return Scaffold(
      backgroundColor: _background,
      appBar: AppBarWidget.defaultAppBar(
        context: context,
        title: context.locale.tempBarcode,
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              SizeConfig.horizontalPadding,
              12,
              SizeConfig.horizontalPadding,
              0,
            ),
            child: Text(
              context.locale.tempBarcodeInfo,
              style: const TextStyle(fontSize: 12, color: _muted),
            ),
          ),
          Expanded(
            child: codes == null
                ? const Center(child: CircularProgressIndicator())
                : codes.isEmpty
                    ? Center(
                        child: Text(
                          context.locale.noTempBarcode,
                          style: const TextStyle(color: _muted),
                        ),
                      )
                    : ListView(
                        padding: EdgeInsets.all(SizeConfig.horizontalPadding),
                        children: codes.map(_item).toList(),
                      ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              SizeConfig.horizontalPadding,
              8,
              SizeConfig.horizontalPadding,
              SizeConfig.bottomPadding + 10,
            ),
            child: NormalTextButtonWidget(
              text: context.locale.createTempBarcode,
              isDisabled: _creating,
              onTap: _create,
            ),
          ),
        ],
      ),
    );
  }

  Widget _item(TempBarcode barcode) {
    final key = _keys.putIfAbsent(barcode.code, () => GlobalKey());
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          RepaintBoundary(
            key: key,
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: BarcodeWidget(
                barcode: Barcode.ean13(),
                data: barcode.code,
                width: 240,
                height: 90,
                style: const TextStyle(fontSize: 14, color: Colors.black),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.print_outlined, size: 18),
                  label: Text(context.locale.shareOrPrint),
                  onPressed: () => _share(barcode.code),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: barcode.usedBy != null
                    ? Text(
                        '${context.locale.tempBarcodeUsed}:\n${barcode.usedBy}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF0F766E),
                        ),
                      )
                    : OutlinedButton.icon(
                        icon: const Icon(Icons.add_box_outlined, size: 18),
                        label: Text(context.locale.registerProduct),
                        onPressed: () => _register(barcode.code),
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
