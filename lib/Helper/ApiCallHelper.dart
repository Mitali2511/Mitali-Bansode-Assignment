import 'package:dio/dio.dart';
import 'package:mitali_bansode_assignment/CommonModel/ApiResultModel.dart';

class ApiCallHelper {
  final Dio dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'x-api-key': 'reqres_c0da86c273a54c1999c70a162124f2a5'
      }
    ),
  );


  // GET
  Future<ApiResultModel<T>> get<T>({
    required String apiUrl,
    required T Function(dynamic data) fromJson,
    Map<String, dynamic>? queryParams,
    Map<String, String>? headers,
  }) async
  {
    try {
      final response = await dio.get(apiUrl);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ApiResultModel.success(fromJson(response.data));
      } else {
        return ApiResultModel(
          error: "Failed to load data: ${response.statusCode}",
        );
      }
    } on DioException catch (e) {
      return ApiResultModel(
        error: _handleDioError(e),
      );
    } catch (e, st) {
      print("Error $e $st");
      return ApiResultModel(
        error: "Unexpected error occurred",
      );
    }
  }

  // POST
  Future<ApiResultModel> postMethod(String url, {dynamic body}) async {
    try {
      final response = await dio.post(url, data: body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ApiResultModel(
          data: response.data,
        );
      } else {
        return ApiResultModel(
          error: "Failed to post data: ${response.statusCode}",
        );
      }
    } on DioException catch (e) {
      return ApiResultModel(
        error: _handleDioError(e),
      );
    } catch (e) {
      return ApiResultModel(
        error: "Unexpected error occurred",
      );
    }
  }

  // DELETE
  Future<ApiResultModel> deleteMethod(String url) async {
    try {
      final response = await dio.delete(url);

      if (response.statusCode == 200 || response.statusCode == 204) {
        return ApiResultModel(
          data: response.data,
        );
      } else {
        return ApiResultModel(
          error: "Failed to delete data: ${response.statusCode}",
        );
      }
    } on DioException catch (e) {
      return ApiResultModel(
        error: _handleDioError(e),
      );
    } catch (e) {
      return ApiResultModel(
        error: "Unexpected error occurred",
      );
    }
  }

  // ERROR HANDLER
  String _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return "Connection timeout. Please try again.";
      case DioExceptionType.receiveTimeout:
        return "Server took too long to respond.";
      case DioExceptionType.badResponse:
        return error.response?.data["message"] ??
            "Server error (${error.response?.statusCode})";
      case DioExceptionType.cancel:
        return "Request was cancelled.";
      case DioExceptionType.connectionError:
        return "No internet connection.";
      default:
        return "Something went wrong.";
    }
  }
}