import 'package:flutter/material.dart';

import '../services/connectivity_service.dart';
import '../services/storage_service.dart';

class SplashController extends ChangeNotifier{

  ConnectivityService connectivityService = ConnectivityService();

  StorageService storageService = StorageService();

  bool isConnected = true;
  bool isLoggedIn = false;

  Future<void> initialize() async{

    isConnected = await connectivityService.checkConnection();

    String? token = await storageService.getToken();

    if(token !=null && token.isNotEmpty){
      isLoggedIn = true;
    }
    else{
      isLoggedIn = false;
    }
     notifyListeners();
  }
}
