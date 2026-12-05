import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A file the person chose. [mime] is worked out from the extension.
class PickedFile {
  const PickedFile({
    required this.name,
    required this.bytes,
    required this.mime,
  });
  final String name;
  final Uint8List bytes;
  final String mime;
}

const resumeExtensions = ['pdf', 'docx', 'png', 'jpg', 'jpeg'];

/// null when the extension is not one we accept.
String? mimeForExtension(String fileName) {
  final dot = fileName.lastIndexOf('.');
  final ext = dot < 0 ? '' : fileName.substring(dot + 1).toLowerCase();
  return switch (ext) {
    'pdf' => 'application/pdf',
    'docx' =>
      'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
    'png' => 'image/png',
    'jpg' || 'jpeg' => 'image/jpeg',
    _ => null,
  };
}

/// Lets the person pick a file. A seam so tests can answer without a real dialog.
abstract class FilePickerService {
  /// null if the person cancelled. [extensions] narrows the dialog, such as ['pdf'].
  Future<PickedFile?> pickDocument({List<String>? extensions});
}

class DeviceFilePickerService implements FilePickerService {
  @override
  Future<PickedFile?> pickDocument({List<String>? extensions}) async {
    final f = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: extensions ?? resumeExtensions,
    );
    if (f == null) return null;
    final bytes = await f.readAsBytes();
    // An unknown type is passed on as empty text so the controller can refuse it.
    return PickedFile(
      name: f.name,
      bytes: bytes,
      mime: mimeForExtension(f.name) ?? '',
    );
  }
}

final filePickerServiceProvider = Provider<FilePickerService>(
  (ref) => DeviceFilePickerService(),
);
