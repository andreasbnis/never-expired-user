import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/notifications/expiry_reminder_service.dart';
import '../../../core/space/space_service.dart';
import '../../../core/utils/toast_info.dart';
import '../../../service_locator.dart';
import '../../../shared/configs/toast_type_parsing.dart';
import '../../../shared/configs/route_config.dart';
import '../../../shared/configs/size_config.dart';
import '../../../shared/extensions/context_parsing.dart';
import '../../../shared/extensions/object_parsing.dart';
import '../../../shared/extensions/string_parsing.dart';
import '../../../shared/extensions/timestamp_parsing.dart';
import '../../../shared/widgets/images/network_image_widget.dart';
import '../../../shared/widgets/states/state_error_widget.dart';
import '../../document/presentation/document_reminders.dart';
import '../../product/data/models/dashboard_summary.dart';
import '../../product/data/models/product_model.dart';
import '../../product/domain/repositories/product_repository.dart';
import '../../product/presentation/cubit/my_products/my_products_cubit.dart';
import '../../product/presentation/pages/product_details_page.dart';
import '../../product/presentation/export_excel.dart';
import '../../temp_barcode/temp_barcode_page.dart';
import '../../product/presentation/pages/stock_out_page.dart';
import 'package:intl/intl.dart';

/// Warna mengikuti prototipe dashboard.
class _DashColors {
  static const background = Color(0xFFF5F6F4);
  static const text = Color(0xFF1B1F1D);
  static const muted = Color(0xFF5B635F);
  static const accent = Color(0xFF0F766E);
  static const line = Color(0xFFEEF0EE);
  static const chip = Color(0xFFE6E9E7);
}

/// Beranda baru: ringkasan stok, perhatian, kedaluwarsa terdekat,
/// akses cepat, dan aktivitas terakhir.
class DashboardView extends StatefulWidget {
  final VoidCallback onOpenInventory;
  final VoidCallback onScan;

  const DashboardView({
    super.key,
    required this.onOpenInventory,
    required this.onScan,
  });

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  DashboardSummary? _summary;
  Object? _error;

  @override
  void initState() {
    super.initState();

    sl<ExpiryReminderService>().pendingAnswer.addListener(_onAnswer);
    sl<SpaceService>().current.addListener(_onSpaceChanged);
    _load().then((_) => _onAnswer());
  }

  @override
  void dispose() {
    sl<ExpiryReminderService>().pendingAnswer.removeListener(_onAnswer);
    sl<SpaceService>().current.removeListener(_onSpaceChanged);

    super.dispose();
  }

  void _onSpaceChanged() {
    setState(() => _summary = null);
    _load();
  }

  /// Jawaban dari tombol notifikasi "Barang ini masih ada?".
  Future<void> _onAnswer() async {
    final service = sl<ExpiryReminderService>();
    final answer = service.pendingAnswer.value;
    if (answer == null || !mounted) {
      return;
    }
    service.pendingAnswer.value = null;

    try {
      await sl<ProductRepository>().confirmFinal(
        batchId: answer.batchId,
        answer: answer.answer,
        space: answer.space,
      );
      if (!mounted) return;
      sl<ToastInfo>().showToast(
        type: ToastType.success,
        message: context.locale.answerSaved,
      );
      BlocProvider.of<MyProductsCubit>(context).init();
    } catch (error) {
      if (!mounted) return;
      sl<ToastInfo>().showToast(
        type: ToastType.error,
        message: error.message,
      );
    }
  }

  Future<void> _reschedule() async {
    final locale = context.locale;
    final texts = ReminderTexts(
        title: locale.reminderTitle,
        in6Months: locale.reminderIn6Months,
        in3Months: locale.reminderIn3Months,
        in1Month: locale.reminderIn1Month,
        in7Days: locale.reminderIn7Days,
        tomorrow: locale.reminderTomorrow,
        today: locale.reminderToday,
        usedUp: locale.answerUsedUp,
        discarded: locale.answerDiscarded,
        stillHave: locale.answerStillHave,
    );
    try {
      final batchesBySpace =
          await sl<ProductRepository>().getActiveBatchesAllSpaces();
      await sl<ExpiryReminderService>().reschedule(
        batchesBySpace: batchesBySpace,
        texts: texts,
      );
    } catch (_) {}
  }

  Future<void> _load() async {
    try {
      final summary = await sl<ProductRepository>().getDashboard();
      if (!mounted) return;
      setState(() {
        _summary = summary;
        _error = null;
      });
      _reschedule();
      rescheduleDocumentReminders(context);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // muat ulang setiap kali daftar barang berubah (tambah, stok keluar, dll.)
    return BlocListener<MyProductsCubit, MyProductsState>(
      listener: (context, state) {
        if (state is MyProductsLoaded) {
          _load();
        }
      },
      child: Container(
        color: _DashColors.background,
        child: RefreshIndicator(
          onRefresh: _load,
          child: _content(context),
        ),
      ),
    );
  }

  Widget _content(BuildContext context) {
    if (_error != null && _summary == null) {
      return ListView(
        children: [
          StateErrorWidget(
            title: context.locale.failed(context.locale.summary),
            description: _error!.message,
          ),
        ],
      );
    }

    final summary = _summary;
    if (summary == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final locale = context.locale;

    return ListView(
      padding: EdgeInsets.fromLTRB(
        SizeConfig.horizontalPadding,
        14,
        SizeConfig.horizontalPadding,
        24,
      ),
      children: [
        if (summary.batches.any((b) => b.isRecalled))
          _recallBanner(summary.batches.where((b) => b.isRecalled).toList()),
        Row(
          children: [
            Expanded(
              child: _statCard(
                locale.totalItems,
                summary.totalItems,
                locale.uniqueProducts,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _statCard(
                locale.totalBatches,
                summary.totalBatches,
                locale.activeBatches,
              ),
            ),
          ],
        ),
        if (sl<SpaceService>().current.value == AppSpace.umkm) ...[
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _moneyCard(
                  locale.stockValue,
                  summary.stockValue,
                  locale.stockValueCaption,
                  _DashColors.text,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _moneyCard(
                  locale.riskValue,
                  summary.riskValue,
                  locale.riskValueCaption,
                  const Color(0xFF991B1B),
                ),
              ),
            ],
          ),
        ],
        const SizedBox(height: 16),
        _sectionTitle(locale.attention),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _attention(
                locale.recall,
                '0',
                const Color(0xFFFDECEC),
                const Color(0xFF991B1B),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _attention(
                locale.expiredLast7Days,
                '${summary.expiredLast7Days}',
                const Color(0xFFF3E8E2),
                const Color(0xFF7C2D12),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _attention(
                locale.within0To7Days,
                '${summary.within0To7Days}',
                const Color(0xFFFDF3E4),
                const Color(0xFF92400E),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _attention(
                locale.minimumStock,
                '0',
                const Color(0xFFE8F0FB),
                const Color(0xFF1E4E8C),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        _attention(
          locale.within8To30Days,
          '${summary.within8To30Days} ${locale.batch}',
          const Color(0xFFFBF6DF),
          const Color(0xFF6B5310),
        ),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(child: _sectionTitle(locale.nearestExpiry)),
            GestureDetector(
              onTap: widget.onOpenInventory,
              child: Text(
                locale.seeAll,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: _DashColors.accent,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        _card(
          summary.nearest.isEmpty
              ? [_emptyRow(locale.noActiveBatches)]
              : summary.nearest.map(_nearestRow).toList(),
        ),
        const SizedBox(height: 16),
        _sectionTitle(locale.quickAccess),
        const SizedBox(height: 8),
        Row(
          children: [
            _quick(Icons.qr_code_scanner, locale.scan, widget.onScan),
            const SizedBox(width: 8),
            _quick(Icons.add, locale.stockIn, widget.onScan),
            const SizedBox(width: 8),
            _quick(
              Icons.remove,
              locale.stockOut,
              () => _onStockOut(summary),
            ),
            const SizedBox(width: 8),
            _quick(
              Icons.inventory_2_outlined,
              locale.inventory,
              widget.onOpenInventory,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          child: ListTile(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            leading: const Icon(
              Icons.table_chart_outlined,
              color: _DashColors.accent,
            ),
            title: Text(
              locale.exportExcel,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Text(
              locale.exportExcelCaption,
              style: const TextStyle(fontSize: 12),
            ),
            trailing: _exporting
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.ios_share, color: _DashColors.muted),
            onTap: _exporting ? null : () => _onExport(summary),
          ),
        ),
        if (sl<SpaceService>().current.value == AppSpace.umkm) ...[
          const SizedBox(height: 8),
          Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            child: ListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              leading: const Icon(
                Icons.qr_code_2,
                color: _DashColors.accent,
              ),
              title: Text(
                locale.tempBarcode,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Text(
                locale.tempBarcodeCaption,
                style: const TextStyle(fontSize: 12),
              ),
              trailing: const Icon(
                Icons.chevron_right,
                color: _DashColors.muted,
              ),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const TempBarcodePage(),
                ),
              ),
            ),
          ),
        ],
        const SizedBox(height: 16),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(text: locale.recentActivity),
              TextSpan(
                text: ' · ${locale.last3Days}',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: _DashColors.muted,
                ),
              ),
            ],
          ),
          style: _titleStyle,
        ),
        const SizedBox(height: 8),
        _card(
          summary.recentMovements.isEmpty
              ? [_emptyRow(locale.noActivity)]
              : summary.recentMovements.map(_activityRow).toList(),
        ),
      ],
    );
  }

  static const _titleStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: _DashColors.text,
  );

  Widget _sectionTitle(String text) => Text(text, style: _titleStyle);

  Widget _statCard(String title, int value, String caption) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 12, color: _DashColors.muted),
          ),
          Text(
            '$value',
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: _DashColors.text,
            ),
          ),
          Text(
            caption,
            style: const TextStyle(fontSize: 11, color: _DashColors.muted),
          ),
        ],
      ),
    );
  }

  Widget _moneyCard(String title, double value, String caption, Color color) {
    final text = NumberFormat.currency(
      locale: 'id',
      symbol: 'Rp ',
      decimalDigits: 0,
    ).format(value);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 12, color: _DashColors.muted),
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              text,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            caption,
            style: const TextStyle(fontSize: 11, color: _DashColors.muted),
          ),
        ],
      ),
    );
  }

  bool _exporting = false;

  Future<void> _onExport(DashboardSummary summary) async {
    setState(() => _exporting = true);
    try {
      final movements = await sl<ProductRepository>().getMovements(days: 90);
      await exportStockToExcel(
        space: sl<SpaceService>().current.value,
        batches: summary.batches,
        movements: movements,
      );
    } catch (error) {
      if (mounted) {
        sl<ToastInfo>().showToast(
          type: ToastType.error,
          message: error.message,
        );
      }
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  Widget _attention(String label, String value, Color bg, Color fg) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: fg,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }

  Widget _card(List<Widget> children) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(children: children),
    );
  }

  Widget _emptyRow(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(fontSize: 13, color: _DashColors.muted),
        ),
      ),
    );
  }

  Widget _nearestRow(ProductModel batch) {
    final days = DashboardSummary.daysLeft(batch);
    final locale = context.locale;

    String tag;
    Color bg;
    Color fg;
    if (days == null) {
      tag = '-';
      bg = _DashColors.chip;
      fg = _DashColors.muted;
    } else if (days < 0) {
      tag = locale.expiredTag;
      bg = const Color(0xFFFDECEC);
      fg = const Color(0xFF991B1B);
    } else if (days == 0) {
      tag = locale.today;
      bg = const Color(0xFFFDECEC);
      fg = const Color(0xFF991B1B);
    } else if (days <= 7) {
      tag = '$days ${locale.days}';
      bg = const Color(0xFFFDF3E4);
      fg = const Color(0xFF92400E);
    } else if (days <= 30) {
      tag = '$days ${locale.days}';
      bg = const Color(0xFFFBF6DF);
      fg = const Color(0xFF6B5310);
    } else {
      tag = '$days ${locale.days}';
      bg = _DashColors.chip;
      fg = _DashColors.muted;
    }

    if (batch.isRecalled) {
      tag = 'RECALL';
      bg = const Color(0xFFB3261E);
      fg = Colors.white;
    }

    final quantity = batch.quantity ?? 0;
    final quantityText = quantity == quantity.roundToDouble()
        ? '${quantity.toInt()}'
        : '$quantity';

    return InkWell(
      onTap: () => _openDetails(batch),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: _DashColors.line)),
        ),
        child: Row(
          children: [
            NetworkImageWidget(
              size: const Size(40, 40),
              fit: BoxFit.cover,
              borderRadius: BorderRadius.circular(10),
              imageUrl: batch.frontImageUrl ?? batch.backImageUrl,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    batch.name?.toCapitalizes() ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: _DashColors.text,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${batch.batchCode ?? '-'} · ${batch.expiryDate?.toDateApi ?? '-'} · $quantityText',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      color: _DashColors.muted,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                tag,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: fg,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _quick(IconData icon, String label, VoidCallback onTap) {
    return Expanded(
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 2),
            child: Column(
              children: [
                Icon(icon, color: _DashColors.accent, size: 22),
                const SizedBox(height: 6),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: _DashColors.text,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _activityRow(StockMovementModel movement) {
    final locale = context.locale;
    final isIn = movement.type == 'masuk';

    String typeLabel;
    switch (movement.type) {
      case 'masuk':
        typeLabel = locale.movementIn;
        break;
      case 'keluar':
        typeLabel = locale.movementOut;
        break;
      case 'pindah':
        typeLabel = locale.movementMove;
        break;
      default:
        typeLabel = locale.movementAdjust;
    }

    final quantity = movement.quantity == movement.quantity.roundToDouble()
        ? '${movement.quantity.toInt()}'
        : '${movement.quantity}';

    final created = movement.created?.toDate();
    String when = '';
    if (created != null) {
      final now = DateTime.now();
      final isToday = created.year == now.year &&
          created.month == now.month &&
          created.day == now.day;
      final time =
          '${created.hour.toString().padLeft(2, '0')}:${created.minute.toString().padLeft(2, '0')}';
      when = isToday
          ? '${locale.today}, $time'
          : '${movement.created?.toDateApi ?? ''}, $time';
    }

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: _DashColors.line)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$typeLabel · ${movement.name?.toCapitalizes() ?? ''} (${movement.batchCode ?? '-'})',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: _DashColors.text,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  when,
                  style: const TextStyle(
                    fontSize: 11,
                    color: _DashColors.muted,
                  ),
                ),
              ],
            ),
          ),
          if (movement.type == 'pindah')
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 130),
              child: Text(
                movement.reason ?? '',
                textAlign: TextAlign.right,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  color: _DashColors.muted,
                ),
              ),
            )
          else
          Text(
            '${isIn ? '+' : '−'}$quantity',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: isIn ? _DashColors.accent : const Color(0xFF991B1B),
            ),
          ),
        ],
      ),
    );
  }

  /// Peringatan recall di atas Ringkasan; ketuk untuk membuka batch pertama.
  Widget _recallBanner(List<ProductModel> recalled) {
    final locale = context.locale;
    final names = recalled
        .map((b) => b.name?.toCapitalizes() ?? '-')
        .toSet()
        .join(', ');
    return InkWell(
      onTap: () => _openDetails(recalled.first),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFFDECEC),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFB3261E)),
        ),
        child: Row(
          children: [
            const Icon(Icons.report, color: Color(0xFFB3261E)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                '${recalled.length} batch ${locale.recallBannerText}: $names',
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF7A1C1C),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openDetails(ProductModel batch) {
    context.goNamed(
      RouteConfig.productDetails.name,
      extra: {
        'params': ProductDetailsPageParams(
          product: batch,
        ),
      },
    );
  }

  Future<void> _onStockOut(DashboardSummary summary) async {
    final products = summary.products;
    if (products.isEmpty) {
      return;
    }

    final product = await showModalBottomSheet<ProductModel>(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.7,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    context.locale.selectProduct,
                    style: _titleStyle,
                  ),
                ),
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    children: products.map((product) {
                      return ListTile(
                        leading: NetworkImageWidget(
                          size: const Size(40, 40),
                          fit: BoxFit.cover,
                          borderRadius: BorderRadius.circular(10),
                          imageUrl:
                              product.frontImageUrl ?? product.backImageUrl,
                        ),
                        title: Text(product.name?.toCapitalizes() ?? ''),
                        subtitle: Text(product.barcode ?? ''),
                        onTap: () => Navigator.of(context).pop(product),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (product == null || !mounted) {
      return;
    }

    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => StockOutPage(product: product),
      ),
    );
    _load();
  }
}
