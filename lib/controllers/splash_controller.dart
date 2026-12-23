import 'package:flutter/material.dart';

import '../services/connectivity_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SplashController extends ChangeNotifier
{

  ConnectivityService connectivityService = ConnectivityService();

  bool isConnected = true;
  bool isLoggedIn = false;

  Future<void> initialize() async{

    isConnected = await connectivityService.checkConnection();

    isLoggedIn = FirebaseAuth.instance.currentUser != null;

     notifyListeners();
  }
}
