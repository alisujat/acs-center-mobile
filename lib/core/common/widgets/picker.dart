import 'dart:io';

import 'package:blog_app/core/utils/cloudinary_file.dart';
import 'package:image_picker/image_picker.dart';

Future<String> uploadImage() async {
  try {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      final imageFile = File(picked.path);
      final imageUrl = await uploadImageToCloudinary(imageFile);
      return imageUrl ?? '';
    } else {
      throw 'Unable to open gallery';
    }
  } catch (error) {
    throw error.toString();
  }
}
