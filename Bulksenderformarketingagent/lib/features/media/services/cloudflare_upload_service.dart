import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;

class UploadedMedia {
  final String url;
  final String filename;
  final int size;
  final String contentType;

  const UploadedMedia({
    required this.url,
    required this.filename,
    required this.size,
    required this.contentType,
  });
}

class CloudflareUploadService {
  static const String _uploadEndpoint =
      'https://marketingpro-media-worker.zestbizar.workers.dev/upload';

  Future<UploadedMedia?> pickAndUpload({
    required String folder,
    List<String>? allowedExtensions,
    FileType type = FileType.any,
  }) async {
    final pickerType =
        allowedExtensions != null && allowedExtensions.isNotEmpty
            ? FileType.custom
            : type;
    final result = await FilePicker.platform.pickFiles(
      type: pickerType,
      allowedExtensions: allowedExtensions,
      withData: true,
    );

    if (result == null || result.files.isEmpty) {
      return null;
    }

    final file = result.files.single;
    final filename = file.name;
    final bytes = file.bytes;
    final path = file.path;

    if (bytes == null && path == null) {
      throw Exception('Selected file data is not available');
    }

    final request = http.MultipartRequest(
      'POST',
      Uri.parse(_uploadEndpoint),
    );

    request.fields['folder'] = folder;

    if (bytes != null) {
      request.files.add(
        http.MultipartFile.fromBytes(
          'file',
          bytes,
          filename: filename,
        ),
      );
    } else {
      request.files.add(
        await http.MultipartFile.fromPath(
          'file',
          path!,
          filename: filename,
        ),
      );
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Upload failed with status ${response.statusCode}');
    }

    final body = response.body;
    final json = body.isNotEmpty ? _decodeJson(body) : <String, dynamic>{};
    if (json['ok'] != true) {
      throw Exception(json['error']?.toString() ?? 'Upload failed');
    }

    return UploadedMedia(
      url: json['url']?.toString() ?? '',
      filename: json['filename']?.toString() ?? filename,
      size: (json['size'] as num?)?.toInt() ?? file.size,
      contentType: json['contentType']?.toString() ?? _guessContentType(filename),
    );
  }

  Map<String, dynamic> _decodeJson(String body) {
    return HttpJson.decode(body);
  }

  String _guessContentType(String filename) {
    final parts = filename.toLowerCase().split('.');
    final ext = parts.length > 1 ? parts.last : '';
    switch (ext) {
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'webp':
        return 'image/webp';
      case 'mp4':
        return 'video/mp4';
      case 'mp3':
        return 'audio/mpeg';
      case 'wav':
        return 'audio/wav';
      case 'pdf':
        return 'application/pdf';
      default:
        return 'application/octet-stream';
    }
  }
}

class HttpJson {
  static Map<String, dynamic> decode(String body) {
    return Map<String, dynamic>.from(
      body.isEmpty ? const <String, dynamic>{} : jsonDecode(body) as Map,
    );
  }
}
