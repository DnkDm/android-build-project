import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class ImageService {
  static Future<String?> pickAndSaveImage() async {
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile == null) return null;

      final imageName = DateTime.now().millisecondsSinceEpoch.toString();

      final tempDir = await getTemporaryDirectory();

      final newPath = '${tempDir.path}/$imageName.jpg';

      await File(pickedFile.path).copy(newPath);

      return imageName;
    } catch (e) {
      return null;
    }
  }
}
