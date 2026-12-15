import 'package:connectivity_plus/connectivity_plus.dart';

class ConnectivityService {

  Connectivity connectivity = Connectivity();

  Future<bool> checkConnection() async{
    List<ConnectivityResult> result = await connectivity.checkConnectivity();

    if(result.contains(ConnectivityResult.none)){
      return false;
    }
    else{
      return true;
    }
  }
}