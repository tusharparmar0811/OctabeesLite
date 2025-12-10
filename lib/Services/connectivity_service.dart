import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

class ConnectivityService extends ChangeNotifier {
  final Connectivity _connectivity = Connectivity();
  ConnectivityResult _currentStatus = ConnectivityResult.none;

  ConnectivityResult get currentStatus => _currentStatus;

  ConnectivityService() {
    _connectivity.onConnectivityChanged.listen((ConnectivityResult result) {
      _currentStatus = result;
      notifyListeners();  // Notify listeners about connectivity change
    });

    _checkInitialStatus();
  }

  Future<void> _checkInitialStatus() async {
    _currentStatus = await _connectivity.checkConnectivity();
    notifyListeners();  // Notify listeners about the initial status
  }
}
