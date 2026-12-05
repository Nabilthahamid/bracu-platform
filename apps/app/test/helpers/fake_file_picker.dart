import 'dart:typed_data';

import 'package:bracu_platform/core/files/file_picker_service.dart';

class FakeFilePicker implements FilePickerService {
  FakeFilePicker(this.file);
  PickedFile? file;
  bool throwOnPick = false;

  @override
  Future<PickedFile?> pickDocument() async {
    if (throwOnPick) throw StateError('dialog failed');
    return file;
  }
}

PickedFile fakePdf({String name = 'fake_resume.pdf', int size = 100}) =>
    PickedFile(
      name: name,
      bytes: Uint8List(size),
      mime: mimeForExtension(name) ?? '',
    );
