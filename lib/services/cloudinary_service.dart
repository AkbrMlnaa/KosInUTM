import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class CloudinaryService {
  static const String CLOUD_NAME = 'ddjcdpevw';
  static const String UPLOAD_PRESET = 'ovoge0rp';

  Future<String> uploadImage(File imageFile) async {
    final uri = Uri.parse(
      'https://api.cloudinary.com/v1_1/$CLOUD_NAME/image/upload',
    );
    final request =
        http.MultipartRequest('POST', uri)
          ..fields['upload_preset'] = UPLOAD_PRESET
          ..files.add(
            await http.MultipartFile.fromPath('file', imageFile.path),
          );

    try {
      final response = await request.send();
      final responseBody = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(responseBody);
        return data['secure_url'];
      } else {
        throw Exception('Failed to upload image to Cloudinary: $responseBody');
      }
    } catch (e) {
      throw Exception(
        'Terjadi kesalahan saat mengupload ke Cloudinary: ${e.toString()}',
      );
    }
  }
}
