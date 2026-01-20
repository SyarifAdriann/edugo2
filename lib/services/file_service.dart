import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:open_file/open_file.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';

class FileService {
  Future<String?> pickFile({
    required FileType type,
    required int maxSizeMB,
    List<String>? allowedExtensions,
  }) async {
    final result = await FilePicker.platform.pickFiles(
      type: type,
      allowedExtensions: allowedExtensions,
    );

    if (result != null && result.files.single.path != null) {
      final file = File(result.files.single.path!);
      final sizeInBytes = await file.length();
      final sizeInMB = sizeInBytes / (1024 * 1024);

      if (sizeInMB > maxSizeMB) {
        throw Exception('File too large. Max size: ${maxSizeMB}MB');
      }

      return file.path;
    }
    return null;
  }

  Future<String> saveFile(String sourcePath, String subFolder) async {
    final docsDir = await getApplicationDocumentsDirectory();
    final filesDir = Directory(join(docsDir.path, 'files', subFolder));

    if (!await filesDir.exists()) {
      await filesDir.create(recursive: true);
    }

    final sourceFile = File(sourcePath);
    final fileName = basename(sourcePath);
    // Add timestamp to filename to avoid collisions
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final newFileName = '${timestamp}_$fileName';
    final destinationPath = join(filesDir.path, newFileName);

    await sourceFile.copy(destinationPath);
    return destinationPath;
  }

  Future<void> openLocalFile(String path) async {
    final result = await OpenFile.open(path);
    if (result.type != ResultType.done) {
      throw Exception('Could not open file: ${result.message}');
    }
  }
}
