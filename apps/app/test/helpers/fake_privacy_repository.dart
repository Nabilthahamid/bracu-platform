import 'package:bracu_platform/core/errors.dart';
import 'package:bracu_platform/features/privacy/models/privacy_models.dart';
import 'package:bracu_platform/features/privacy/repositories/privacy_repository.dart';

class FakePrivacyRepository implements PrivacyRepository {
  Map<ConsentPurpose, bool> consents = {};
  List<DataRequest> requests = [];
  DataFailure? failNextWith;
  final calls = <String>[];

  void _maybeFail() {
    final f = failNextWith;
    if (f != null) {
      failNextWith = null;
      throw DataException(f);
    }
  }

  @override
  Future<Map<ConsentPurpose, bool>> latestConsents() async {
    _maybeFail();
    return Map.of(consents);
  }

  @override
  Future<void> setConsent(ConsentPurpose purpose, bool granted) async {
    calls.add('consent:${purpose.db}:$granted');
    _maybeFail();
    consents = {...consents, purpose: granted};
  }

  @override
  Future<List<DataRequest>> myRequests() async => List.of(requests);

  @override
  Future<void> createRequest(RequestKind kind, String? detail) async {
    calls.add('request:${kind.db}:${detail ?? ''}');
    _maybeFail();
    requests = [
      DataRequest(id: 'r${requests.length + 1}', kind: kind, status: 'open'),
      ...requests,
    ];
  }
}
