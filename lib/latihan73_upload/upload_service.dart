import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import '../core/dio_error.dart';
class UploadService {
 final Dio _dio = Dio(
 BaseOptions(
 baseUrl: 'https://api.escuelajs.co/api/v1',
 connectTimeout: const Duration(seconds: 15),
 receiveTimeout: const Duration(seconds: 30),
 ),
 );
 /// Mengunggah [file] lalu mengembalikan URL foto di server.
 Future<String> uploadFoto(
 XFile file, {
 void Function(double progress)? onProgress,
 }) async {
 final bytes = await file.readAsBytes();
 final formData = FormData.fromMap({
 // nama field harus 'file' sesuai dokumentasi API
 'file': MultipartFile.fromBytes(bytes, filename: file.name),
 });
 try {
 final res = await _dio.post<Map<String, dynamic>>(
 '/files/upload',
 data: formData,
 onSendProgress: (terkirim, total) {
 if (total > 0) onProgress?.call(terkirim / total);
 },
 );
 return res.data!['location'] as String;
 } on DioException catch (e) {
 throw mapDioError(e);
 }
 }
}
