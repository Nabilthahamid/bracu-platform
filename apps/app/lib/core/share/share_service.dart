import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

/// Where shared links point. Set with `--dart-define=APP_BASE_URL=...`. ASSUMPTION: the
/// pilot has no public domain yet, so the default is the local web address.
const appBaseUrl = String.fromEnvironment(
  'APP_BASE_URL',
  defaultValue: 'http://127.0.0.1:8080',
);

/// The deep link for one opportunity. The page behind it asks the person to sign in first.
String opportunityLink(String id, {String base = appBaseUrl}) =>
    '$base/opportunities/$id';

/// The deep link for one business listing.
String businessLink(String id, {String base = appBaseUrl}) =>
    '$base/business/$id';

/// A seam so tests do not open the system share sheet.
abstract class ShareService {
  Future<void> share({required String text, String? subject});
}

class DeviceShareService implements ShareService {
  @override
  Future<void> share({required String text, String? subject}) async {
    await SharePlus.instance.share(ShareParams(text: text, subject: subject));
  }
}

final shareServiceProvider = Provider<ShareService>(
  (ref) => DeviceShareService(),
);
