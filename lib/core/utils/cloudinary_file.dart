import 'dart:io';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

Future<String?> uploadImageToCloudinary(File imageFile) async {
  final cloudName = dotenv.env['CLOUDINARY_CLOUD_NAME']!;
  const uploadPreset = 'acs_center_sujat';

  final url =
      Uri.parse("https://api.cloudinary.com/v1_1/$cloudName/image/upload");

  final request = http.MultipartRequest('POST', url)
    ..fields['upload_preset'] = uploadPreset
    ..files.add(await http.MultipartFile.fromPath('file', imageFile.path));

  final response = await request.send();
  final resStr = await response.stream.bytesToString();

  if (response.statusCode == 200) {
    final json = jsonDecode(resStr);
    final url = json['secure_url']; // The image URL
    return url;
  } else {
    print("Cloudinary Upload Error: ${response.statusCode}");
    return null;
  }
}
