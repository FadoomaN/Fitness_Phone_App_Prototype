import 'package:connectivity_plus/connectivity_plus.dart';




class netwrk {




  Future<bool> checkNetworkConnection() async {

    bool isConnected = false;
    var connectivityResult = await (Connectivity().checkConnectivity());
    
    
    if (connectivityResult == ConnectivityResult.mobile) {
      print("Mobile data connection");
      bool isConnected = true;
      return isConnected;
    }
    
    else if (connectivityResult == ConnectivityResult.wifi) {
      print("WiFi connection");
      bool isConnected = true;
      return isConnected;
    }
    
    else {
      print("No internet connection");
      bool isConnected = false;
    }

    await Future.delayed(Duration(seconds: 5));
    
    return isConnected;


  }







}