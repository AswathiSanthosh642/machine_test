import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:machine_test/models/Shows.dart';

class ApiServices {
  // Use a fresh Dio instance for the proxy call
  final Dio _dio = Dio();

  Future<List<Shows>?> fetchShows() async {
    try {
      // Standard CORS proxy URL for development
       String targetUrl ="https://api.tvmaze.com/shows";

      
      final response = await _dio.get(targetUrl);

      if (response.statusCode == 200) {
        // AllOrigins returns the data inside a 'contents' field as a String
        final List contents = response.data as List;

        
        return contents.map((e) => Shows.fromJson(e)).toList();
      }
      return null;
    } on DioException catch (e) {
      print("Network Error: ${e.message}");
      rethrow;
    } catch (e) {
      print("Unexpected Error: $e");
      rethrow;
    }
  }
}
