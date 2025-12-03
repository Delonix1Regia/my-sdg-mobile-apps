import 'package:app1/data/models/analytics_model.dart';
import 'package:app1/data/repositories/analytics_repository.dart';
import 'package:flutter/material.dart';


class AnalyticsViewModel extends ChangeNotifier {
  final AnalyticsRepository _repository = AnalyticsRepository();

  AnalyticsModel? analytics;
  bool isLoading = true;
  String? errorMessage;

  Future<void> loadData() async {
    try {
      isLoading = true;
      notifyListeners();

      analytics = await _repository.fetchAnalytics();
      errorMessage = null;
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshData() async {
    await loadData();
  }
}
