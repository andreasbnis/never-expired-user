import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../../service_locator.dart';
import '../../../shared/configs/size_config.dart';
import '../../../shared/extensions/context_parsing.dart';
import '../../../shared/extensions/object_parsing.dart';
import '../../../shared/extensions/timestamp_parsing.dart';
import '../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../../../shared/widgets/buttons/normal_text_button_widget.dart';
import '../../../shared/widgets/dialogs/error_dialog_widget.dart';
import '../data/document_model.dart';
import '../data/document_repository.dart';
import 'document_reminders.dart';

const _accent = Color(0xFF0F766E);
const _muted = Color(0xFF5B635F);
const _background = Color(0xFFF5F6F4);

int? _daysLeft(Timestamp? expiry) {
  final date = expiry?.toDate();
  if (date == null) return null;
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  return DateTime(date.year, date.month, date.day).difference(today).inDays;
}

/// Menu Dokumen: satu tombol per jenis (SIM, STNK, Paspor).
class DocumentsPage extends StatefulWidget {
  const DocumentsPage({super.key});

  @override
  State<DocumentsPage> createState() => _DocumentsPageState();
}

class _DocumentsPageState extends State<DocumentsPage> {
  List<DocumentModel>? _documents;
  Object? _error;

  @override
  void initState() {
    super.initState();

    _load();
  }

  Future<void> _load() async {
    try {
      final documents = await sl<DocumentRepository>().getAll();
      if (!mounted) return;
      setState(() {
        _documents = documents;
        _error = null;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _error = error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final documents = _documents;

    return Scaffold(
      backgroundColor: _background,
      appBar: AppBarWidget.defaultAppBar(
        context: context,
        title: context.locale.documents,
      ),
      body: _error != null
          ? Center(child: Text(_error!.message))
          : documents == null
              ? const Center(child: CircularProgressIndicator())
              : ListView(
                  padding: EdgeInsets.all(SizeConfig.horizontalPadding),
                  children: [
                    for (final type in DocumentType.values)
                      _typeCard(
                        type,
                        documents.where((doc) => doc.type == type).toList(),
                      ),
                    const SizedBox(height: 8),
                    Text(
                      context.locale.documentPrivacyNote,
                      style: const TextStyle(fontSize: 12, color: _muted),
                    ),
                  ],
                ),
    );
  }

  Widget _typeCard(DocumentType type, List<DocumentModel> documents) {
    final nearest = documents.isEmpty ? null : documents.first;
    final days = _daysLeft(nearest?.expiryDate);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () async {
            await Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => DocumentListPage(type: type),
              ),
            );
            _load();
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(
                  type == DocumentType.passport
                      ? Icons.menu_book_outlined
                      : type == DocumentType.stnk
                          ? Icons.directions_car_outlined
                          : Icons.badge_outlined,
                  color: _accent,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        documentTypeName(context, type),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        nearest == null
                            ? context.locale.noDocuments
                            : '${documents.length} · ${context.locale.validUntil} ${nearest.expiryDate?.toDateApi ?? '-'}',
                        style: const TextStyle(fontSize: 12, color: _muted),
                      ),
                    ],
                  ),
                ),
                if (days != null) _DaysTag(days: days),
                const Icon(Icons.chevron_right, color: _muted),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DaysTag extends StatelessWidget {
  final int days;

  const _DaysTag({required this.days});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
    String text;
    if (days < 0) {
      text = context.locale.docExpired;
      bg = const Color(0xFFFDECEC);
      fg = const Color(0xFF991B1B);
    } else if (days <= 30) {
      text = '$days ${context.locale.days}';
      bg = const Color(0xFFFDF3E4);
      fg = const Color(0xFF92400E);
    } else {
      text = '$days ${context.locale.days}';
      bg = const Color(0xFFE6E9E7);
      fg = _muted;
    }
    return Container(
      margin: const EdgeInsets.only(right: 4),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: fg),
      ),
    );
  }
}

/// Daftar dokumen satu jenis + tombol Tambah Dokumen.
class DocumentListPage extends StatefulWidget {
  final DocumentType type;

  const DocumentListPage({super.key, required this.type});

  @override
  State<DocumentListPage> createState() => _DocumentListPageState();
}

class _DocumentListPageState extends State<DocumentListPage> {
  List<DocumentModel>? _all;

  @override
  void initState() {
    super.initState();

    _load();
  }

  Future<void> _load() async {
    try {
      final documents = await sl<DocumentRepository>().getAll();
      if (!mounted) return;
      setState(() => _all = documents);
      rescheduleDocumentReminders(context, documents: documents);
    } catch (error) {
      if (!mounted) return;
      setState(() => _all = []);
    }
  }

  @override
  Widget build(BuildContext context) {
    final documents =
        _all?.where((doc) => doc.type == widget.type).toList();

    return Scaffold(
      backgroundColor: _background,
      appBar: AppBarWidget.defaultAppBar(
        context: context,
        title: documentTypeName(context, widget.type),
      ),
      body: Column(
        children: [
          Expanded(
            child: documents == null
                ? const Center(child: CircularProgressIndicator())
                : documents.isEmpty
                    ? Center(
                        child: Text(
                          context.locale.noDocuments,
                          style: const TextStyle(color: _muted),
                        ),
                      )
                    : ListView(
                        padding: EdgeInsets.all(SizeConfig.horizontalPadding),
                        children: documents.map(_item).toList(),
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
              text: context.locale.addDocument,
              onTap: () => _openForm(null),
            ),
          ),
        ],
      ),
    );
  }

  Widget _item(DocumentModel document) {
    final label = (document.label ?? '').trim();
    final days = _daysLeft(document.expiryDate);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => _openForm(document),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label.isEmpty
                            ? documentTypeName(context, widget.type)
                            : label,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${context.locale.validUntil} ${document.expiryDate?.toDateApi ?? '-'}',
                        style: const TextStyle(fontSize: 12, color: _muted),
                      ),
                    ],
                  ),
                ),
                if (days != null) _DaysTag(days: days),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openForm(DocumentModel? document) async {
    final changed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (context) => _DocumentForm(
        type: widget.type,
        document: document,
      ),
    );
    if (changed == true) {
      _load();
    }
  }
}

class _DocumentForm extends StatefulWidget {
  final DocumentType type;
  final DocumentModel? document;

  const _DocumentForm({required this.type, this.document});

  @override
  State<_DocumentForm> createState() => _DocumentFormState();
}

class _DocumentFormState extends State<_DocumentForm> {
  late final _labelController =
      TextEditingController(text: widget.document?.label ?? '');
  late DateTime? _date = widget.document?.expiryDate?.toDate();
  bool _saving = false;

  @override
  void dispose() {
    _labelController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.document != null;
    final dateText = _date == null
        ? context.locale.selectDate
        : '${_date!.year}-${_date!.month.toString().padLeft(2, '0')}-${_date!.day.toString().padLeft(2, '0')}';

    return Padding(
      padding: EdgeInsets.only(
        left: SizeConfig.horizontalPadding,
        right: SizeConfig.horizontalPadding,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom +
            SizeConfig.bottomPadding +
            16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '${isEdit ? context.locale.editDocument : context.locale.addDocument} · ${documentTypeName(context, widget.type)}',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _labelController,
            maxLength: 30,
            decoration: InputDecoration(
              labelText: context.locale.documentLabel,
              hintText: context.locale.documentLabelHint,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            context.locale.validUntil,
            style: const TextStyle(fontSize: 13, color: _muted),
          ),
          const SizedBox(height: 6),
          OutlinedButton.icon(
            icon: const Icon(Icons.calendar_today_outlined),
            label: Text(dateText),
            onPressed: _pickDate,
          ),
          const SizedBox(height: 16),
          NormalTextButtonWidget(
            text: context.locale.save,
            isDisabled: _date == null || _saving,
            onTap: _save,
          ),
          if (isEdit) ...[
            const SizedBox(height: 8),
            TextButton(
              onPressed: _saving ? null : _delete,
              child: Text(
                context.locale.deleteDocument,
                style: const TextStyle(color: Color(0xFF991B1B)),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? now,
      firstDate: DateTime(now.year - 10),
      lastDate: DateTime(now.year + 30),
    );
    if (picked != null) {
      setState(() => _date = picked);
    }
  }

  Future<void> _save() async {
    final date = _date;
    if (date == null) return;
    setState(() => _saving = true);
    try {
      await sl<DocumentRepository>().save(
        DocumentModel(
          id: widget.document?.id,
          type: widget.type,
          label: _labelController.text,
          expiryDate: Timestamp.fromDate(
            DateTime(date.year, date.month, date.day),
          ),
        ),
      );
      if (mounted) Navigator.of(context).pop(true);
    } catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      context.showDialog(
        child: ErrorDialogWidget(
          title: context.locale.failed(context.locale.save),
          description: error.message,
        ),
      );
    }
  }

  Future<void> _delete() async {
    final id = widget.document?.id;
    if (id == null) return;
    setState(() => _saving = true);
    try {
      await sl<DocumentRepository>().delete(id);
      if (mounted) Navigator.of(context).pop(true);
    } catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
    }
  }
}
