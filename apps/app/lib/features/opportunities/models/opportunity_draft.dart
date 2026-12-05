import 'package:freezed_annotation/freezed_annotation.dart';

import 'opportunity.dart';

part 'opportunity_draft.freezed.dart';

/// What the post form holds. [toParams] gives the arguments of create_opportunity.
@freezed
abstract class OpportunityDraft with _$OpportunityDraft {
  const OpportunityDraft._();
  const factory OpportunityDraft({
    @Default(OpportunityType.job) OpportunityType type,
    @Default('') String title,
    @Default('') String organization,
    @Default('') String description,
    @Default([]) List<String> skills,
    double? minCgpa,
    @Default('') String degree,
    @Default('') String location,
    @Default(false) bool isRemote,
    DateTime? deadlineAt,
    @Default('') String applyUrl,
    @Default('') String applyEmail,
    @Default(false) bool hasReferral,
  }) = _OpportunityDraft;

  static OpportunityDraft fromOpportunity(Opportunity o) => OpportunityDraft(
    type: o.type,
    title: o.title,
    organization: o.organization ?? '',
    description: o.description ?? '',
    skills: o.skills,
    minCgpa: o.minCgpa,
    degree: o.degree ?? '',
    location: o.location ?? '',
    isRemote: o.isRemote ?? false,
    deadlineAt: o.deadlineAt,
    applyUrl: o.applyUrl ?? '',
    applyEmail: o.applyEmail ?? '',
    hasReferral: o.hasReferral,
  );

  Map<String, dynamic> toParams() => {
    'p_type': type.name,
    'p_title': title.trim(),
    'p_organization': organization.trim(),
    'p_description': description.trim(),
    'p_skills': skills,
    'p_min_cgpa': minCgpa,
    'p_degree': degree.trim().isEmpty ? null : degree.trim(),
    'p_location': location.trim().isEmpty ? null : location.trim(),
    'p_is_remote': isRemote,
    'p_deadline': deadlineAt?.toUtc().toIso8601String(),
    'p_apply_url': applyUrl.trim().isEmpty ? null : applyUrl.trim(),
    'p_apply_email': applyEmail.trim().isEmpty ? null : applyEmail.trim(),
    'p_has_referral': hasReferral,
  };
}
