
import 'package:connectivity_plus/connectivity_plus.dart';

class network {

  bool isConnected = false;

  Future<bool> checkNetworkConnection() async {


    final connectivityResult = await Connectivity().checkConnectivity();

    if (connectivityResult.contains(ConnectivityResult.mobile)) {
      print("Mobile data connection");
      isConnected = true;
    }

    else if (connectivityResult.contains(ConnectivityResult.wifi)) {
      print("WiFi connection");
      isConnected = true;
    }

    else if (connectivityResult.contains(ConnectivityResult.ethernet)) {
      print("Ethernet connection");
      isConnected = true;
    }

    else {
      print("No network connection");
      isConnected = false;
    }

    return isConnected;
  }



}
