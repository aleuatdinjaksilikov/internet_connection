
import 'package:flutter/material.dart';
import 'package:internet_connection_app/ConnectivityService.dart';

class ConnectivityWidget extends StatefulWidget {
  const ConnectivityWidget({super.key});

  @override
  State<ConnectivityWidget> createState() => _ConnectivityWidgetState();
}

class _ConnectivityWidgetState extends State<ConnectivityWidget> {
  final ConnectivityService _connectivityService = ConnectivityService();
  bool isConnected = false;

  void listenToConnectivity() {
    _connectivityService.connectivityStreamController.stream.listen((status){
        setState(()=> isConnected=status);
    });
  }

  @override
  void initState() {
    super.initState();
    _connectivityService.checkInitialConnection().then((status){
      setState(()=> isConnected=status);
    });

    listenToConnectivity();
  }

  @override
  void dispose() {
    _connectivityService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Connectivity'),),
      body: Center(
        child: Text(
          isConnected ? "Connected" : "No Connection",
          style: TextStyle(fontSize: 24, color: isConnected ? Colors.green : Colors.red),
        ),
      ),
    );
  }
}
