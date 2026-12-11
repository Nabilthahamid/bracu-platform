import 'package:material_ui/material_ui.dart';

import 'account_scope.dart';
import 'core/config/app_config.dart';
import 'core/supabase/supabase_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Fails loudly at start-up if SUPABASE_URL or SUPABASE_PUBLISHABLE_KEY is missing.
  final config = AppConfig.fromEnvironment();
  await initSupabase(config);
  runApp(const AccountScope());
}
