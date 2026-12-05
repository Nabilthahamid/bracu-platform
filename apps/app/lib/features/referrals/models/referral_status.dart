/// The seven referral states, as the database spells them.
enum ReferralStatus {
  requested('requested'),
  referred('referred'),
  interview('interview'),
  outcomeOffer('outcome_offer'),
  outcomeRejected('outcome_rejected'),
  withdrawn('withdrawn'),
  declined('declined');

  const ReferralStatus(this.db);
  final String db;

  static ReferralStatus fromDb(String? v) => ReferralStatus.values.firstWhere(
    (e) => e.db == v,
    orElse: () => ReferralStatus.requested,
  );

  /// requested, referred or interview: counts toward the 3-request limit and keeps the
  /// resume link alive.
  bool get isOpen => this == requested || this == referred || this == interview;
}

/// Who may make which move, mirroring `referral_transition` in the database (which is the
/// real check). The app uses it only to decide which buttons to show.
List<ReferralStatus> nextMoves(ReferralStatus from, {required bool asStudent}) {
  final out = <ReferralStatus>[];
  if (asStudent && from.isOpen) out.add(ReferralStatus.withdrawn);
  if (!asStudent && from == ReferralStatus.requested) {
    out.addAll([ReferralStatus.referred, ReferralStatus.declined]);
  }
  if (from == ReferralStatus.referred) {
    out.addAll([ReferralStatus.interview, ReferralStatus.outcomeRejected]);
  }
  if (from == ReferralStatus.interview) {
    out.addAll([ReferralStatus.outcomeOffer, ReferralStatus.outcomeRejected]);
  }
  return out;
}
