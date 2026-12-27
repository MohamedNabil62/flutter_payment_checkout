import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio();

  Future<Response<dynamic>> post(
      {required Map<String, dynamic> body,
      required String url,
      required String token,
      Map<String, String>? headers,
      String? contentType}) async {
    final response = await _dio.post<dynamic>(url,
        data: body,
        options: Options(
          contentType: contentType,
          headers: headers ?? {'Authorization': "Bearer $token"},
        ));

    return response;
  }
}
