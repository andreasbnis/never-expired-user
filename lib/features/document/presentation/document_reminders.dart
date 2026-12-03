import 'package:flutter/widgets.dart';

import '../../../core/notifications/expiry_reminder_service.dart';
import '../../../service_locator.dart';
import '../../../shared/extensions/context_parsing.dart';
import '../data/document_model.dart';
import '../data/document_repository.dart';

String documentTypeName(BuildContext context, DocumentType type) {
  switch (type) {
    case DocumentType.sim:
      return context.locale.documentSim;
    case DocumentType.stnk:
      return context.locale.documentStnk;
    case DocumentType.passport:
      return context.locale.documentPassport;
  }
}

/// Jadwalkan ulang pengingat dokumen. Jika [documents] kosong (null),
/// data diambil dulu dari Firestore.
Future<void> rescheduleDocumentReminders(
  BuildContext context, {
  List<DocumentModel>? documents,
}) async {
  try {
    final locale = context.locale;
    final typeNames = {
      for (final type in DocumentType.values)
        type: documentTypeName(context, type),
    };
    final texts = ReminderTexts(
      title: locale.documentReminderTitle,
      in6Months: locale.reminderIn6Months,
      in3Months: locale.reminderIn3Months,
      in1Month: locale.reminderIn1Month,
      in7Days: locale.reminderIn7Days,
      tomorrow: locale.docExpiresTomorrow,
      today: locale.docExpiresToday,
      usedUp: locale.answerUsedUp,
      discarded: locale.answerDiscarded,
      stillHave: locale.answerStillHave,
    );
    final list = documents ?? await sl<DocumentRepository>().getAll();
    await sl<ExpiryReminderService>().rescheduleDocuments(
      documents: list,
      title: locale.documentReminderTitle,
      typeNames: typeNames,
      texts: texts,
      tomorrow: locale.docExpiresTomorrow,
      today: locale.docExpiresToday,
    );
  } catch (_) {
    // dicoba lagi saat beranda dimuat
  }
}
