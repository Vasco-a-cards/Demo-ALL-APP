// lib/core/services/connectivity_provider.dart

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'connectivity_service.dart';

part 'connectivity_provider.g.dart';

/// Provider for ConnectivityService singleton
@Riverpod(keepAlive: true)
ConnectivityService connectivityService(ConnectivityServiceRef ref) {
  final service = ConnectivityService();

  // Dispose when provider is disposed
  ref.onDispose(() {
    service.dispose();
  });

  return service;
}

/// Provider for connectivity stream
///
/// Provides real-time connectivity status updates
@riverpod
Stream<bool> connectivityStream(ConnectivityStreamRef ref) {
  final connectivityService = ref.watch(connectivityServiceProvider);
  return connectivityService.connectivityStream;
}

/// Provider for current connectivity status
///
/// Returns true if connected, false otherwise
@riverpod
Future<bool> isConnected(IsConnectedRef ref) async {
  final connectivityService = ref.watch(connectivityServiceProvider);
  return connectivityService.isConnected;
}
