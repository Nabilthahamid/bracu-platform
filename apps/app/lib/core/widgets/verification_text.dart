import '../../l10n/app_localizations.dart';

/// Readable name of a verification method (bracu_email, alumni_record, manual_review).
String verificationMethodText(AppLocalizations l, String method) =>
    switch (method) {
      'alumni_record' => l.methodAlumniRecord,
      'manual_review' => l.methodManualReview,
      _ => l.methodBracuEmail,
    };
