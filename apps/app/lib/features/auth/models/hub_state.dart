import 'package:flutter/foundation.dart';

/// The tabs on the account page.
enum HubCategory { all, career, learning, community, account, staff }

/// Which greeting fits an hour of the day (0 to 23).
enum DayPart { morning, afternoon, evening }

DayPart dayPartOf(int hour) {
  if (hour >= 5 && hour < 12) return DayPart.morning;
  if (hour >= 12 && hour < 17) return DayPart.afternoon;
  return DayPart.evening;
}

/// What the person has chosen on the account page. Kept only while the app is open.
@immutable
class HubState {
  const HubState({
    this.category = HubCategory.all,
    this.query = '',
    this.favourites = const {},
  });
  final HubCategory category;
  final String query;

  /// Keys of the starred tiles.
  final Set<String> favourites;

  bool get searching => query.trim().isNotEmpty;

  /// Whether a tile is shown. A search looks in every category.
  bool shows({required HubCategory tile, required String title, String? subtitle}) {
    if (searching) {
      return '$title ${subtitle ?? ''}'.toLowerCase().contains(query.trim().toLowerCase());
    }
    return category == HubCategory.all || category == tile;
  }

  HubState copyWith({HubCategory? category, String? query, Set<String>? favourites}) => HubState(
    category: category ?? this.category,
    query: query ?? this.query,
    favourites: favourites ?? this.favourites,
  );
}
