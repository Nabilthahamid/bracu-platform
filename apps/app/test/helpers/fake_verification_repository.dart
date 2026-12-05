import 'package:bracu_platform/core/errors.dart';
import 'package:bracu_platform/features/verification/models/verification_models.dart';
import 'package:bracu_platform/features/verification/repositories/verification_repository.dart';

class FakeVerificationRepository implements VerificationRepository {
  List<VerificationRecord> records = [];
  DataFailure? failNextWith;
  ClaimFailure? claimFailNextWith;
  final calls = <String>[];

  @override
  Future<List<VerificationRecord>> myVerifications() async {
    final f = failNextWith;
    if (f != null) {
      failNextWith = null;
      throw DataException(f);
    }
    return List.of(records);
  }

  @override
  Future<void> claimRecord(String token) async {
    calls.add('claim:$token');
    final f = claimFailNextWith;
    if (f != null) {
      claimFailNextWith = null;
      throw ClaimException(f);
    }
    records = [
      const VerificationRecord(
        id: 'v-claim',
        method: 'alumni_record',
        status: 'approved',
      ),
      ...records,
    ];
  }
}
