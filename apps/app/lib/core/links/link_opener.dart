import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens a link outside the app. A seam so tests do not launch anything.
abstract class LinkOpener {
  Future<bool> open(String url);
}

class DeviceLinkOpener implements LinkOpener {
  @override
  Future<bool> open(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return false;
    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}

final linkOpenerProvider = Provider<LinkOpener>((ref) => DeviceLinkOpener());
