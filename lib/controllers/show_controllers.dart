import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:machine_test/models/Shows.dart';
import 'package:machine_test/services/api_services.dart';

class ShowControllers extends ChangeNotifier {
  final ApiServices apiServices = ApiServices();

  List<Shows> shows = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> getShows() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final fetchedShows = await apiServices.fetchShows();
      if (fetchedShows != null) {
        shows = fetchedShows;
      } else {
        errorMessage = "No shows found";
      }
    } on DioException catch (e) {
      // Handling the connection error specifically for Web/CORS
      if (e.type == DioExceptionType.connectionError) {
        errorMessage = "Connection error. If you are on Web, this is likely a CORS issue. Please try running on an Android/iOS emulator.";
      } else {
        errorMessage = "Network Error: ${e.message}";
      }
    } catch (e) {
      errorMessage = "An unexpected error occurred: $e";
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
