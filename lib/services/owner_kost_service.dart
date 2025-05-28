import 'dart:convert';
import 'package:rbac_flutter/models/owner_kost_model.dart';
import 'package:http/http.dart' as http;

class OwnerKostService {
  final String _baseUrl = "http://localhost:3000/api";

  Future<OwnerKostModel> register({
    required String fullname,
    required String noTelp,
    required String nik,
    required String alamat,
    required String userId,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("${_baseUrl}/kostowner"),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'fullname': fullname,
          'noTelp': noTelp,
          'nik': nik,
          'alamat': alamat,
          'userId': userId,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> fullApiResponse = json.decode(response.body);

        final Map<String, dynamic> ownerData =
            fullApiResponse['data'] as Map<String, dynamic>;

        return OwnerKostModel.fromJson(ownerData);
      } else {
        final Map<String, dynamic> errorData = jsonDecode(response.body);
        final String errorMessage =
            errorData['message'] ?? errorData['error'] ?? 'Unknown error';
        throw Exception('Gagal mendaftarkan pemilik kost: $errorMessage');
      }
    } catch (e) {
      if (e is FormatException) {
        throw Exception(
          'Terjadi kesalahan format data dari server: ${e.message}',
        );
      } else if (e is http.ClientException) {
        throw Exception('Terjadi kesalahan koneksi ke server: ${e.message}');
      } else {
        throw Exception('Terjadi kesalahan tidak terduga: ${e.toString()}');
      }
    }
  }

  Future<OwnerKostModel?> fetchOwnerKostByUserId(String userId) async {
    try {
      final response = await http.get(
        Uri.parse("$_baseUrl/kostowner/$userId"),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        if (responseData['success'] == true && responseData['data'] != null) {
          final Map<String, dynamic> ownerData =
              responseData['data'] as Map<String, dynamic>;
          return OwnerKostModel.fromJson(ownerData);
        } else {
          return null;
        }
      } else if (response.statusCode == 404) {
        return null;
      } else {
        final Map<String, dynamic> errorData = jsonDecode(response.body);
        throw Exception(
          'Gagal mengambil data pemilik kost: ${errorData['message'] ?? 'Kesalahan tidak diketahui'}',
        );
      }
    } catch (e) {
      if (e is FormatException) {
        throw Exception(
          'Terjadi kesalahan format data dari server: ${e.message}',
        );
      } else if (e is http.ClientException) {
        throw Exception('Terjadi kesalahan koneksi ke server: ${e.message}');
      } else {
        throw Exception('Terjadi kesalahan tidak terduga: ${e.toString()}');
      }
    }
  }

  Future<OwnerKostModel> update({
    required String userId,
    required String fullname,
    required String noTelp,
    required String nik,
    required String alamat,
  }) async {
    try {
      final response = await http.patch(
        Uri.parse("$_baseUrl/kostowner/$userId"),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'fullname': fullname,
          'noTelp': noTelp,
          'nik': nik,
          'alamat': alamat,
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);
        if (responseData['success'] == true && responseData['data'] != null) {
          return OwnerKostModel.fromJson(
            responseData['data'] as Map<String, dynamic>,
          );
        } else {
          throw Exception(
            'Gagal memperbarui pemilik kost: ${responseData['message'] ?? 'Data tidak valid'}',
          );
        }
      } else {
        final Map<String, dynamic> errorData = jsonDecode(response.body);
        throw Exception(
          'Gagal memperbarui pemilik kost: ${errorData['message'] ?? 'Kesalahan tidak diketahui'}',
        );
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan saat memperbarui: ${e.toString()}');
    }
  }

  // Delete
  Future<void> delete(String userId) async {
    try {
      final response = await http.delete(
        Uri.parse("$_baseUrl/kostowner/$userId"),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode != 200 && response.statusCode != 204) {
        final Map<String, dynamic> errorData = jsonDecode(response.body);
        throw Exception(
          'Gagal menghapus pemilik kost: ${errorData['message'] ?? 'Kesalahan tidak diketahui'}',
        );
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan saat menghapus: ${e.toString()}');
    }
  }
}
