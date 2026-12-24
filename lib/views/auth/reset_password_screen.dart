import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import '../../core/widgets/custom_text_field.dart';
import '../../core/widgets/validators.dart';
import '../../services/auth_service.dart';
import '../../core/widgets/error_message.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() {
    return _ResetPasswordScreenState();
  }
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen>
{
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController emailCtrl = TextEditingController();

  @override
  void dispose(){
    emailCtrl.dispose();
    super.dispose();
  }

  Future<void> resetPassword() async{
    if(!formKey.currentState!.validate()){
      return;
    }
    String message = 'If This Email is Registered, a Reset Link has been Sent';
    
    try{
      await AuthService().resetPassword(emailCtrl.text.trim());
    }
    catch(e){
      message = ErrorMessage.from(e);
    }
    
    if(!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
  
  @override
  Widget build(BuildContext context) 
  {
    Column column = Column(children: [
      CustomTextField(controller: emailCtrl, label: 'Email', icon: Icons.email,validator: Validators.email),
      
      ElevatedButton(onPressed: resetPassword, child: const Text('Send Rest Link')),
    ]);

    Form form = Form(key: formKey, child: column);

    Scaffold scaffold = Scaffold(appBar: AppBar(title: const Text('Reset Password')),
      body: SingleChildScrollView(padding: const EdgeInsets.all(25),child: form));

    return scaffold;
  }
}
