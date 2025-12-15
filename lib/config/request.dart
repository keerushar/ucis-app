import 'dart:io';

import 'package:dio/dio.dart';

Future<void> sendAudioFile(String filePath) async {
  final dio = Dio();
  final file = File(filePath);

  String fileName = file.path.split('/').last;

  FormData formData = FormData.fromMap({
    'file': await MultipartFile.fromFile(file.path, filename: fileName),
  });

  try {
    final response = await dio.post(
      'https://07a4-49-244-85-122.ngrok-free.app/transcribe',
      data: formData,
      options: Options(headers: {
        "Content-Type": "multipart/form-data",
      }),
    );

    print("Response: ${response.data}");
  } catch (e) {
    print("Error: $e");
  }
}
