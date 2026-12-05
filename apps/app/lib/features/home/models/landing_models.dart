/// Who a feature is mainly for. The landing page lets a visitor pick one.
enum Audience { all, student, alumni, staff }

/// One of the platform's ten features, as shown on the landing page.
/// This is static information, so there is no repository behind it.
class FeatureInfo {
  const FeatureInfo({
    required this.number,
    required this.live,
    required this.audiences,
  });

  /// 1 to 10: matches F1 to F10 in the project scope.
  final int number;

  /// true: usable in this version. false: planned ("coming soon").
  final bool live;

  /// Who it is best for. Everyone sees it under "Everyone".
  final Set<Audience> audiences;

  String get code => 'F$number';

  bool isFor(Audience a) => a == Audience.all || audiences.contains(a);
}

/// ASSUMPTION: F1, F4 and F6 are usable today; the rest open step by step (see docs/build-plan.md).
const features = <FeatureInfo>[
  FeatureInfo(
    number: 1,
    live: true,
    audiences: {Audience.student, Audience.alumni, Audience.staff},
  ),
  FeatureInfo(
    number: 2,
    live: false,
    audiences: {Audience.student, Audience.alumni},
  ),
  FeatureInfo(
    number: 3,
    live: false,
    audiences: {Audience.student, Audience.alumni},
  ),
  FeatureInfo(
    number: 4,
    live: true,
    audiences: {Audience.student, Audience.alumni, Audience.staff},
  ),
  FeatureInfo(
    number: 5,
    live: false,
    audiences: {Audience.student, Audience.alumni},
  ),
  FeatureInfo(
    number: 6,
    live: true,
    audiences: {Audience.student, Audience.alumni, Audience.staff},
  ),
  FeatureInfo(
    number: 7,
    live: false,
    audiences: {Audience.student, Audience.alumni},
  ),
  FeatureInfo(
    number: 8,
    live: false,
    audiences: {Audience.student, Audience.alumni},
  ),
  FeatureInfo(
    number: 9,
    live: false,
    audiences: {Audience.student, Audience.staff},
  ),
  FeatureInfo(number: 10, live: false, audiences: {Audience.staff}),
];

List<FeatureInfo> featuresFor(Audience a) =>
    features.where((f) => f.isFor(a)).toList();

class LandingState {
  const LandingState({this.audience = Audience.all, this.openFeature});

  final Audience audience;

  /// Feature number whose card is open, or null.
  final int? openFeature;

  List<FeatureInfo> get visible => featuresFor(audience);
}
