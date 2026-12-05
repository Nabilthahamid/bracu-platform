import 'package:bracu_platform/core/files/file_picker_service.dart';
import 'package:bracu_platform/features/resume/models/resume_models.dart';
import 'package:bracu_platform/features/resume/repositories/resume_repository.dart';

class FakeResumeRepository implements ResumeRepository {
  /// What [fetch] returns, one answer per call; the last one repeats.
  List<ResumeSuggestion> answers = [
    const ResumeSuggestion(id: 'sg1', status: ParseStatus.ready),
  ];
  ResumeFailure? uploadFailsWith;
  ResumeFailure? fetchFailsWith;
  final calls = <String>[];
  var _fetches = 0;

  @override
  Future<String> uploadAndRequest(PickedFile file) async {
    calls.add('upload:${file.name}:${file.mime}');
    final f = uploadFailsWith;
    if (f != null) throw ResumeException(f);
    return 'sg1';
  }

  @override
  Future<ResumeSuggestion> fetch(String id) async {
    calls.add('fetch');
    final f = fetchFailsWith;
    if (f != null) throw ResumeException(f);
    final i = _fetches < answers.length ? _fetches : answers.length - 1;
    _fetches++;
    return answers[i];
  }

  @override
  Future<void> decide(String id, {required bool accepted}) async {
    calls.add('decide:$accepted');
  }
}
