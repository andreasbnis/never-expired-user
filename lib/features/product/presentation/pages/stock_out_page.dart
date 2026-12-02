import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/toast_info.dart';
import '../../../../service_locator.dart';
import '../../../../shared/configs/color_config.dart';
import '../../../../shared/configs/size_config.dart';
import '../../../../shared/configs/text_style_config.dart';
import '../../../../shared/configs/toast_type_parsing.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/object_parsing.dart';
import '../../../../shared/extensions/string_parsing.dart';
import '../../../../shared/extensions/timestamp_parsing.dart';
import '../../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../../../../shared/widgets/buttons/normal_text_button_widget.dart';
import '../../../../shared/widgets/dialogs/error_dialog_widget.dart';
import '../../../../shared/widgets/forms/text_form_field_widget.dart';
import '../../../../shared/widgets/states/state_error_widget.dart';
import '../../data/models/product_model.dart';
import '../../data/models/stock_allocation.dart';
import '../../domain/repositories/product_repository.dart';
import '../cubit/my_products/my_products_cubit.dart';
import '../widgets/select_stock_reason_widget.dart';

/// Stok keluar dengan saran FEFO (First Expired, First Out):
/// batch yang paling cepat kedaluwarsa diambil lebih dulu.
class StockOutPage extends StatefulWidget {
  final ProductModel product;

  const StockOutPage({
    super.key,
    required this.product,
  });

  @override
  State<StockOutPage> createState() => _StockOutPageState();
}

class _StockOutPageState extends State<StockOutPage> {
  final _quantityController = TextEditingController(text: '1');
  final List<TextEditingController> _takeControllers = [];

  List<ProductModel>? _batches;
  Object? _error;
  StockReason _reason = StockReason.used;

  @override
  void initState() {
    super.initState();

    _load();
  }

  @override
  void dispose() {
    _quantityController.dispose();
    for (final controller in _takeControllers) {
      controller.dispose();
    }

    super.dispose();
  }

  Future<void> _load() async {
    try {
      final barcode = widget.product.barcode;
      final batches = barcode == null
          ? <ProductModel>[]
          : await sl<ProductRepository>().getActiveBatches(barcode: barcode);

      for (final controller in _takeControllers) {
        controller.dispose();
      }
      _takeControllers
        ..clear()
        ..addAll(batches.map((_) => TextEditingController()));

      setState(() {
        _batches = batches;
        _error = null;
      });
      _applyFefo();
    } catch (error) {
      setState(() {
        _error = error;
      });
    }
  }

  double get _requested => double.tryParse(_quantityController.text) ?? 0;

  double get _totalStock {
    return (_batches ?? []).fold(0, (sum, batch) {
      return sum + (batch.quantity ?? 0);
    });
  }

  double get _totalTaken {
    return _takeControllers.fold(0, (sum, controller) {
      return sum + (double.tryParse(controller.text) ?? 0);
    });
  }

  String _format(double value) {
    return value == value.roundToDouble()
        ? value.toInt().toString()
        : value.toString();
  }

  void _applyFefo() {
    final allocations = StockAllocation.fefo(
      batches: _batches ?? [],
      quantity: _requested,
    );
    setState(() {
      for (var i = 0; i < allocations.length; i++) {
        final take = allocations[i].quantity;
        _takeControllers[i].text = take > 0 ? _format(take) : '';
      }
    });
  }

  String? get _problem {
    if (_requested <= 0) {
      return null;
    }
    if (_requested > _totalStock) {
      return context.locale.quantityExceedsStock;
    }
    final batches = _batches ?? [];
    for (var i = 0; i < batches.length; i++) {
      final take = double.tryParse(_takeControllers[i].text) ?? 0;
      if (take < 0 || take > (batches[i].quantity ?? 0)) {
        return context.locale.quantityExceedsStock;
      }
    }
    if ((_totalTaken - _requested).abs() > 0.0001) {
      return context.locale.allocationMismatch;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget.defaultAppBar(
        context: context,
        title: context.locale.stockOut,
      ),
      body: _body(context),
    );
  }

  Widget _body(BuildContext context) {
    if (_error != null) {
      return StateErrorWidget(
        title: context.locale.failed(context.locale.stockOut),
        description: _error!.message,
      );
    }
    final batches = _batches;
    if (batches == null) {
      return const Center(child: CircularProgressIndicator());
    }
    if (batches.isEmpty) {
      return Center(
        child: Text(
          context.locale.noActiveBatches,
          style: TextStyleConfig.title3,
        ),
      );
    }

    final problem = _problem;

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: EdgeInsets.all(SizeConfig.horizontalPadding),
            children: [
              Text(
                widget.product.name?.toCapitalizes() ?? '',
                style: TextStyleConfig.title4,
              ),
              const SizedBox(height: 4),
              Text(
                '${context.locale.totalStock}: ${_format(_totalStock)}',
                style: TextStyleConfig.description4.copyWith(
                  color: ColorConfig.black3,
                ),
              ),
              const SizedBox(height: 16),
              TextFormFieldWidget(
                title: context.locale.quantityToTake,
                controller: _quantityController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (_) => _applyFefo(),
              ),
              const SizedBox(height: 16),
              Text(
                context.locale.reason,
                style: TextStyleConfig.title3,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [StockReason.used, StockReason.sold].map((reason) {
                  return ChoiceChip(
                    label: Text(
                      SelectStockReasonWidget.label(context, reason),
                    ),
                    selected: _reason == reason,
                    onSelected: (_) => setState(() => _reason = reason),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      context.locale.fefoSuggestion,
                      style: TextStyleConfig.description4.copyWith(
                        color: ColorConfig.black3,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: _applyFefo,
                    child: Text(context.locale.useFefoSuggestion),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              for (var i = 0; i < batches.length; i++)
                _batchRow(context, batches[i], _takeControllers[i]),
              if (problem != null) ...[
                const SizedBox(height: 12),
                Text(
                  problem,
                  style: TextStyleConfig.description4.copyWith(
                    color: ColorConfig.redError,
                  ),
                ),
              ],
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            SizeConfig.horizontalPadding,
            10,
            SizeConfig.horizontalPadding,
            SizeConfig.bottomPadding + 10,
          ),
          child: NormalTextButtonWidget(
            text: context.locale.confirm,
            isDisabled: problem != null || _requested <= 0,
            onTap: _onConfirm,
          ),
        ),
      ],
    );
  }

  Widget _batchRow(
    BuildContext context,
    ProductModel batch,
    TextEditingController controller,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: ColorConfig.divider),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  batch.batchCode ?? '-',
                  style: TextStyleConfig.title3,
                ),
                const SizedBox(height: 2),
                Text(
                  '${context.locale.expirationDate}: ${batch.expiryDate?.toDateApi ?? '-'}',
                  style: TextStyleConfig.description4,
                ),
                Text(
                  '${context.locale.remaining}: ${_format(batch.quantity ?? 0)}',
                  style: TextStyleConfig.description4.copyWith(
                    color: ColorConfig.black3,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 90,
            child: TextFormFieldWidget(
              hintText: context.locale.takeFromBatch,
              controller: controller,
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              onChanged: (_) => setState(() {}),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _onConfirm() async {
    final batches = _batches ?? [];
    final allocations = <StockAllocation>[
      for (var i = 0; i < batches.length; i++)
        StockAllocation(
          batch: batches[i],
          quantity: double.tryParse(_takeControllers[i].text) ?? 0,
        ),
    ];

    try {
      context.showFullScreenLoading();

      await sl<ProductRepository>().stockOut(
        allocations: allocations,
        reason: _reason,
      );

      if (!mounted) return;
      context.hideFullScreenLoading;

      sl<ToastInfo>().showToast(
        type: ToastType.success,
        message: context.locale.success(context.locale.stockOut),
      );

      // muat ulang daftar di beranda
      BlocProvider.of<MyProductsCubit>(context).init();

      Navigator.of(context).pop(true);
    } catch (error) {
      if (!mounted) return;
      context.hideFullScreenLoading;

      context.showDialog(
        child: ErrorDialogWidget(
          title: context.locale.failed(context.locale.stockOut),
          description: error.message,
        ),
      );
    }
  }
}
