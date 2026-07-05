import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum ConnectivityStatus { isConnected, isDisconnected }

class ConnectivityService {
  final Connectivity _connectivity = Connectivity();

  /// Returns the current connectivity status.
  Future<ConnectivityStatus> checkConnectivity() async {
    final result = await _connectivity.checkConnectivity();
    return _mapResult(result);
  }

  /// A stream of connectivity status changes.
  Stream<ConnectivityStatus> get connectivityStream {
    return _connectivity.onConnectivityChanged.map((result) => _mapResult(result));
  }

  ConnectivityStatus _mapResult(dynamic results) {
    if (results is List) {
      if (results.isEmpty || results.contains(ConnectivityResult.none)) {
        return ConnectivityStatus.isDisconnected;
      }
      return ConnectivityStatus.isConnected;
    } else {
      if (results == ConnectivityResult.none) {
        return ConnectivityStatus.isDisconnected;
      }
      return ConnectivityStatus.isConnected;
    }
  }
}

final connectivityServiceProvider = Provider<ConnectivityService>((ref) {
  return ConnectivityService();
});

final connectivityStatusProvider = StreamProvider<ConnectivityStatus>((ref) {
  return ref.watch(connectivityServiceProvider).connectivityStream;
});
