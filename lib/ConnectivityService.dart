
import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectivityService {
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> _subscription;

  StreamController<bool> connectivityStreamController = StreamController.broadcast();

  ConnectivityService() {
    _subscription = _connectivity.onConnectivityChanged.listen((List<ConnectivityResult> result){
        connectivityStreamController.add(hasConnection(result));
    });
  }

  bool hasConnection(List<ConnectivityResult> result){
    return result.contains(ConnectivityResult.mobile) || result.contains(ConnectivityResult.wifi);
  }

  Future<bool> checkInitialConnection() async{
    List<ConnectivityResult> result = await _connectivity.checkConnectivity();
    return hasConnection(result);
  }

  Future<bool> hasInternet() async {
    try {
      final result = await InternetAddress.lookup('google.com');

      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        return true;
      }
    } on SocketException catch (_) {
      return false;
    }

    return false;
  }

  void dispose(){
    _subscription.cancel();
    connectivityStreamController.close();
  }
}