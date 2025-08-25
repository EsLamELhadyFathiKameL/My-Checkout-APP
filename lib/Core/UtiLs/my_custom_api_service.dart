import 'package:dio/dio.dart';

class MyCustomAPIService {
  Future<Response> myCustomPostRequestMethod({
    required String urL,
    required body,
    required String token,
    Map<String, String>? headers,
    String? contentType,
  }) async {
    var response = await Dio().post(
      urL,
      data: body,
      options: Options(
        contentType: contentType,
        headers: headers ?? {"Authorization": "Bearer $token"},
      ),
    );
    return response;
  }
}
