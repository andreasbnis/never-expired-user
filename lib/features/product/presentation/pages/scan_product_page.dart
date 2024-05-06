import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../../core/observers/logger.dart';
import '../../../../shared/configs/size_config.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/exception_parsing.dart';
import '../../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../widgets/checking_product_widget.dart';

class ScanProductPage extends StatefulWidget {
  const ScanProductPage({super.key});

  @override
  State<ScanProductPage> createState() => _ScanProductPageState();
}

class _ScanProductPageState extends State<ScanProductPage>
    with WidgetsBindingObserver {
  final controller = MobileScannerController(
    returnImage: false,
  );
  StreamSubscription<Object?>? _subscription;

  @override
  void initState() {
    super.initState();

    // Start listening to lifecycle changes.
    WidgetsBinding.instance.addObserver(this);

    // Start listening to the barcode events.
    _subscription = controller.barcodes.listen(_handleBarcode);

    // Finally, start the scanner itself.
    unawaited(controller.start());
  }

  Future<void> _handleBarcode(Object? barcode) async {
    Logger.success('Scanned barcode: $barcode');

    final barcodes = controller.barcodes;
    Logger.success('Scanned barcodes: $barcodes');

    if (!(await barcodes.isEmpty)) {
      // if barcodes is multiple, get the first one
      final barcode = await barcodes.first;
      final displayValue = barcode.barcodes.first.displayValue;
      Logger.success('Scanned displayValue: $displayValue');

      if (displayValue != null && _subscription != null) {
        // pause scanning
        pauseScanner();

        // show bottom sheet
        await context.showDialog(
          child: CheckingProductWidget(
            barcode: displayValue,
          ),
        );

        // resume scanning
        resumeScanner();
      }
    }
  }

  @override
  void dispose() {
    super.dispose();

    controller.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // If the controller is not ready, do not try to start or stop it.
    // Permission dialogs can trigger lifecycle changes before the controller is ready.
    if (!controller.value.isInitialized) {
      return;
    }

    switch (state) {
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
        return;
      case AppLifecycleState.resumed:
        // Restart the scanner when the app is resumed.
        // Don't forget to resume listening to the barcode events.
        _subscription = controller.barcodes.listen(_handleBarcode);

        unawaited(controller.start());
      case AppLifecycleState.inactive:
        // Stop the scanner when the app is paused.
        // Also stop the barcode events subscription.
        unawaited(_subscription?.cancel());
        _subscription = null;
        unawaited(controller.stop());
    }
  }

  void pauseScanner() {
    unawaited(_subscription?.cancel());
    _subscription = null;
    unawaited(controller.stop());
  }

  void resumeScanner() {
    _subscription = controller.barcodes.listen(_handleBarcode);
    unawaited(controller.start());
  }

  @override
  Widget build(BuildContext context) {
    final scanWindow = Rect.fromCenter(
      center: MediaQuery.sizeOf(context).center(Offset.zero),
      width: context.width * 0.8,
      height: context.height * 0.6,
    );

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Center(
                  child: MobileScanner(
                    controller: controller,
                    errorBuilder: (context, error, child) {
                      return Text("error: ${error.message}");
                    },
                    overlayBuilder: (context, constraints) {
                      return Stack(
                        children: [
                          ValueListenableBuilder(
                            valueListenable: controller,
                            builder: (context, value, child) {
                              if (!value.isInitialized ||
                                  !value.isRunning ||
                                  value.error != null) {
                                return const SizedBox();
                              }

                              return CustomPaint(
                                painter: ScannerOverlay(scanWindow: scanWindow),
                              );
                            },
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: SizeConfig.horizontalPadding,
                            ),
                            child: Column(
                              children: [
                                SizedBox(
                                  height: SizeConfig.topPadding,
                                ),
                                SafeArea(
                                  child: AppBarWidget.withCloseButton(
                                    title: 'Scan Product',
                                    context: context,
                                    backgroundColor: Colors.transparent,
                                    titleColor: Colors.white,
                                    iconColor: Colors.white,
                                  ),
                                ),
                                const Spacer(),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    ToggleFlashlightButton(
                                      controller: controller,
                                    ),
                                    SwitchCameraButton(
                                      controller: controller,
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: SizeConfig.bottomPadding,
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ScannerOverlay extends CustomPainter {
  const ScannerOverlay({
    required this.scanWindow,
    this.borderRadius = 12.0,
  });

  final Rect scanWindow;
  final double borderRadius;

  @override
  void paint(Canvas canvas, Size size) {
    // TODO: use `Offset.zero & size` instead of Rect.largest
    // we need to pass the size to the custom paint widget
    final backgroundPath = Path()..addRect(Rect.largest);

    final cutoutPath = Path()
      ..addRRect(
        RRect.fromRectAndCorners(
          scanWindow,
          topLeft: Radius.circular(borderRadius),
          topRight: Radius.circular(borderRadius),
          bottomLeft: Radius.circular(borderRadius),
          bottomRight: Radius.circular(borderRadius),
        ),
      );

    final backgroundPaint = Paint()
      ..color = Colors.black.withOpacity(0.5)
      ..style = PaintingStyle.fill
      ..blendMode = BlendMode.dstOut;

    final backgroundWithCutout = Path.combine(
      PathOperation.difference,
      backgroundPath,
      cutoutPath,
    );

    final borderPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0;

    final borderRect = RRect.fromRectAndCorners(
      scanWindow,
      topLeft: Radius.circular(borderRadius),
      topRight: Radius.circular(borderRadius),
      bottomLeft: Radius.circular(borderRadius),
      bottomRight: Radius.circular(borderRadius),
    );

    // First, draw the background,
    // with a cutout area that is a bit larger than the scan window.
    // Finally, draw the scan window itself.
    canvas.drawPath(backgroundWithCutout, backgroundPaint);
    canvas.drawRRect(borderRect, borderPaint);
  }

  @override
  bool shouldRepaint(ScannerOverlay oldDelegate) {
    return scanWindow != oldDelegate.scanWindow ||
        borderRadius != oldDelegate.borderRadius;
  }
}

class ToggleFlashlightButton extends StatelessWidget {
  const ToggleFlashlightButton({required this.controller, super.key});

  final MobileScannerController controller;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: controller,
      builder: (context, state, child) {
        if (!state.isInitialized || !state.isRunning) {
          return const SizedBox.shrink();
        }

        switch (state.torchState) {
          case TorchState.auto:
            return IconButton(
              color: Colors.white,
              iconSize: 32,
              icon: const Icon(Icons.flash_auto),
              onPressed: () async {
                await controller.toggleTorch();
              },
            );
          case TorchState.off:
            return IconButton(
              color: Colors.white,
              iconSize: 32,
              icon: const Icon(Icons.flash_off),
              onPressed: () async {
                await controller.toggleTorch();
              },
            );
          case TorchState.on:
            return IconButton(
              color: Colors.white,
              iconSize: 32,
              icon: const Icon(Icons.flash_on),
              onPressed: () async {
                await controller.toggleTorch();
              },
            );
          case TorchState.unavailable:
            return const Icon(
              Icons.no_flash,
              color: Colors.grey,
            );
        }
      },
    );
  }
}

class SwitchCameraButton extends StatelessWidget {
  const SwitchCameraButton({required this.controller, super.key});

  final MobileScannerController controller;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: controller,
      builder: (context, state, child) {
        if (!state.isInitialized || !state.isRunning) {
          return const SizedBox.shrink();
        }

        final int? availableCameras = state.availableCameras;
        if (availableCameras != null && availableCameras < 2) {
          return const SizedBox.shrink();
        }

        final Widget icon;
        switch (state.cameraDirection) {
          case CameraFacing.front:
            icon = const Icon(Icons.camera_front);
          case CameraFacing.back:
            icon = const Icon(Icons.camera_rear);
        }

        return IconButton(
          iconSize: 32,
          icon: icon,
          color: Colors.white,
          onPressed: () async {
            // show fullscreen loading
            context.showFullScreenLoading;

            await Future.wait([
              controller.switchCamera(),
              Future.delayed(const Duration(milliseconds: 500)),
            ]);

            // hide fullscreen loading
            context.hideFullScreenLoading;
          },
        );
      },
    );
  }
}
