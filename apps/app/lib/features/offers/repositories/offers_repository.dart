import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/supabase/supabase_provider.dart';
import '../../opportunities/repositories/opportunity_repository.dart';
import '../models/offer_settings.dart';

/// Reads and writes the signed-in alumnus's own `alumni_open_to` row. Row Level Security
/// lets a person touch only their own row, and only alumni may create it.
abstract class OffersRepository {
  Future<OfferSettings> load();
  Future<void> save(OfferSettings settings);
}

class SupabaseOffersRepository implements OffersRepository {
  SupabaseOffersRepository(this._c);
  final SupabaseClient _c;

  String get _uid => _c.auth.currentUser?.id ?? '';

  @override
  Future<OfferSettings> load() async {
    try {
      final row = await _c
          .from('alumni_open_to')
          .select()
          .eq('user_id', _uid)
          .maybeSingle();
      return OfferSettings.fromRow(row);
    } catch (e) {
      throw mapOpportunityError(e);
    }
  }

  @override
  Future<void> save(OfferSettings s) async {
    try {
      await _c.from('alumni_open_to').upsert({
        'user_id': _uid,
        ...OfferSettings.toRow(s),
      });
    } catch (e) {
      throw mapOpportunityError(e);
    }
  }
}

final offersRepositoryProvider = Provider<OffersRepository>(
  (ref) => SupabaseOffersRepository(ref.watch(supabaseClientProvider)),
);
