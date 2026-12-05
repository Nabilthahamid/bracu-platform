import 'package:bracu_platform/core/errors.dart';
import 'package:bracu_platform/features/staff/models/staff_models.dart';
import 'package:bracu_platform/features/staff/repositories/staff_repository.dart';

class FakeStaffRepository implements StaffRepository {
  FakeStaffRepository({
    this.roles = const {},
    List<PendingVerification>? pending,
  }) : pending = pending ?? [];

  Set<String> roles;
  List<PendingVerification> pending;
  DataFailure? failNextWith;
  final calls = <String>[];

  @override
  Future<Set<String>> myRoles() async => roles;

  @override
  Future<List<PendingVerification>> pendingVerifications() async {
    final f = failNextWith;
    if (f != null) {
      failNextWith = null;
      throw DataException(f);
    }
    return List.of(pending);
  }

  @override
  Future<void> review(
    String verificationId, {
    required bool approve,
    String? note,
  }) async {
    calls.add('review:$verificationId:$approve:${note ?? ''}');
    final f = failNextWith;
    if (f != null) {
      failNextWith = null;
      throw DataException(f);
    }
    pending = pending.where((p) => p.id != verificationId).toList();
  }
}

List<PendingVerification> fakePending() => const [
  PendingVerification(
    id: 'v1',
    method: 'manual_review',
    personName: 'Fake Person One',
    personEmail: 'one@example.test',
  ),
  PendingVerification(
    id: 'v2',
    method: 'alumni_record',
    personName: 'Fake Person Two',
    personEmail: 'two@example.test',
  ),
];
