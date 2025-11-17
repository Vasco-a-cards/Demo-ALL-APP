// lib/core/services/connectivity_service.dart

import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:rxdart/rxdart.dart';

/// Service to monitor network connectivity status
///
/// Provides:
/// - Real-time connectivity status stream
/// - Distinction between WiFi, Mobile, and No connection
/// - Connectivity change notifications
///
/// Usage:
/// ```dart
/// final connectivityService = ConnectivityService();
/// connectivityService.connectivityStream.listen((isConnected) {
///   if (isConnected) {
///     // Trigger sync
///   }
/// });
/// ```
class ConnectivityService {
  final Connectivity _connectivity = Connectivity();
  final BehaviorSubject<bool> _isConnectedSubject = BehaviorSubject<bool>.seeded(true);
  StreamSubscription<List<ConnectivityResult>>? _subscription;

  /// Stream that emits true when connected, false when disconnected
  Stream<bool> get connectivityStream => _isConnectedSubject.stream;

  /// Current connectivity status
  bool get isConnected => _isConnectedSubject.value;

  ConnectivityService() {
    _init();
  }

  /// Initialize connectivity monitoring
  void _init() {
    // Check initial connectivity
    _connectivity.checkConnectivity().then((results) {
      _updateConnectivity(results);
    });

    // Listen to connectivity changes
    _subscription = _connectivity.onConnectivityChanged.listen((results) {
      _updateConnectivity(results);
    });
  }

  /// Update connectivity status based on results
  void _updateConnectivity(List<ConnectivityResult> results) {
    final hasConnection = results.any((result) =>
        result == ConnectivityResult.wifi ||
        result == ConnectivityResult.mobile ||
        result == ConnectivityResult.ethernet);

    final previousState = _isConnectedSubject.value;
    _isConnectedSubject.add(hasConnection);

    // Log connectivity changes
    if (hasConnection && !previousState) {
      print('📡 Network connection restored');
    } else if (!hasConnection && previousState) {
      print('📡 Network connection lost');
    }
  }

  /// Get detailed connectivity type
  Future<ConnectivityType> getConnectivityType() async {
    final results = await _connectivity.checkConnectivity();

    if (results.contains(ConnectivityResult.wifi)) {
      return ConnectivityType.wifi;
    } else if (results.contains(ConnectivityResult.mobile)) {
      return ConnectivityType.mobile;
    } else if (results.contains(ConnectivityResult.ethernet)) {
      return ConnectivityType.ethernet;
    } else {
      return ConnectivityType.none;
    }
  }

  /// Wait for connection to be restored
  ///
  /// Returns a future that completes when connection is available
  /// Useful for retry logic
  Future<void> waitForConnection({Duration? timeout}) async {
    if (isConnected) return;

    final completer = Completer<void>();

    final subscription = connectivityStream.listen((connected) {
      if (connected && !completer.isCompleted) {
        completer.complete();
      }
    });

    try {
      if (timeout != null) {
        await completer.future.timeout(timeout);
      } else {
        await completer.future;
      }
    } finally {
      await subscription.cancel();
    }
  }

  /// Dispose resources
  void dispose() {
    _subscription?.cancel();
    _isConnectedSubject.close();
  }
}

/// Enum for connectivity types
enum ConnectivityType {
  wifi,
  mobile,
  ethernet,
  none,
}
