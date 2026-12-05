import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/app_config.dart';
import 'secure_session_storage.dart';

/// Initialises Supabase with the public URL and publishable key only.
Future<void> initSupabase(AppConfig config) => Supabase.initialize(
  url: config.supabaseUrl,
  publishableKey: config.supabasePublishableKey,
  authOptions: const FlutterAuthClientOptions(
    localStorage: SecureSessionStorage(),
  ),
);

/// Only repositories may read this provider.
final supabaseClientProvider = Provider<SupabaseClient>(
  (ref) => Supabase.instance.client,
);
