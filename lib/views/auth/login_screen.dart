import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:hirengo/services/auth_service.dart';
import 'package:hirengo/core/widgets/validators.dart';
import 'package:hirengo/views/auth/reset_password_screen.dart';

import '../../core/widgets/custom_text_field.dart';
import '../../core/widgets/loading_widget.dart';
import '../opportunity_feed_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() {
    return _LoginScreenState();
  }
}

class _LoginScreenState extends State<LoginScreen>
{
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController emailctrl = TextEditingController();
  TextEditingController passctrl = TextEditingController();
  bool isLoading = false;

  @override
  void dispose(){
    emailctrl.dispose();
    passctrl.dispose();
    super.dispose();
  }

  Future<void> login() async{
    if(!formKey.currentState!.validate()){
      return;
    }
    setState(() {
      isLoading = true;
    });
    try{
      await AuthService().login(emailctrl.text.trim(), passctrl.text);
      if(!mounted) return;
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context){
        return const OpportunityFeedScreen();
      }),(route)=> false);
    }
    on FirebaseException catch(e){
      if(!mounted) return;
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message ?? 'Login Failed')));
    }
  }

  @override
  Widget build(BuildContext context)
  {
   Column column = Column(children: [
     CustomTextField(controller: emailctrl, label: 'Email', icon: Icons.email,validator: Validators.email),
     
     CustomTextField(controller: passctrl, label: 'Password', icon: Icons.lock,validator: Validators.required),

     const SizedBox(height: 15),

     isLoading ? const LoadingWidget() : ElevatedButton(onPressed: login, child: const Text('Login')),
     
     TextButton(onPressed: (){
       Navigator.push(context, MaterialPageRoute(builder: (context){
         return const ResetPasswordScreen();
       }));
     }, child: const Text('Forgot Password?')),

     TextButton(onPressed: (){
       Navigator.push(context, MaterialPageRoute(builder: (context){
         return const RegisterScreen();
       }));
     }, child: const Text('New Candidate? Register')),
   ],);

   Form form = Form(key: formKey,child: column);

   SingleChildScrollView scrollView = SingleChildScrollView(padding: const EdgeInsets.all(25),child: form);

   Scaffold scaffold = Scaffold(appBar: AppBar(title: const Text('Login')),body: scrollView);

   return scaffold;
  }
}
