class Validators {

  static String? required(String? value){
    if(value == null || value.trim().isEmpty){
      return 'This Field is Required';
    }
    return null;
  }

  static String? email(String? value){
    if(value == null || !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value.trim())){
      return 'Enter a Valid Email';
    }
    return null;
  }

  static String? phone(String? value){
    if(value == null || !RegExp(r'^[0-9]{10}$').hasMatch(value.trim())){
      return 'Enter 10 Digit Phone Number';
    }
    return null;
  }

  static String? password(String? value){
    if(value == null || value.length < 6){
      return 'Password Must be at Least 6 Characters';
    }
    return null;
  }
}