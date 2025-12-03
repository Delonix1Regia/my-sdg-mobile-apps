import 'package:app1/data/models/log_model.dart';
import 'package:app1/data/repositories/log_repository.dart';
import 'package:flutter/material.dart';

class LogViewModel extends ChangeNotifier {
  final LogRepository _repository = LogRepository();

  bool isLoading = true;
  List<LogModel> logs = [];
  String? errorMessage;

  Future<void> fetchLogs() async {
    try {
      isLoading = true;
      notifyListeners();

      logs = await _repository.fetchLogs();
      errorMessage = null;
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshLogs() async {
    await fetchLogs();
  }
}
