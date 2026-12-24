import 'dart:async';

import 'package:firebase_core/firebase_core.dart';

class ErrorMessage {

  static String from(Object error){
    if(error is TimeoutException){
      return 'Network is Slow. Check Your Internet';
    }
    if(error is FirebaseException){
      switch(error.code){
        case 'invalid-credential':
        case 'wrong-password':
        case 'user-not-found':
          return 'Wrong Email or Password';

        case 'email-already-in-use':
          return'This Email is Already Registered';

        case 'user-disabled':
          return'Your Account is Disabled';

        case 'network-request-failed':
        case 'unavailable':
          return 'No Internet Connection';

        case 'too-many-request':
          return 'Too Many Attempts. Try Again Later';

        case 'permission-denied':
          return 'You Do Not Have Permission';
      }
    }
    return 'Something Went Wrong. Try Again';
  }
}