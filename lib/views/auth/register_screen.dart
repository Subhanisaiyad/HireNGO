import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import '../../core/widgets/custom_text_field.dart';
import '../../core/widgets/loading_widget.dart';
import '../../core/widgets/validators.dart';
import '../../services/auth_service.dart';
import '../opportunity_feed_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() {
    return _RegisterScreenState();
  }
}

class _RegisterScreenState extends State<RegisterScreen>
{
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController nameCtrl = TextEditingController();
  TextEditingController emailCtrl = TextEditingController();
  TextEditingController phoneCtrl = TextEditingController();
  TextEditingController passCtrl = TextEditingController();
  bool isLoading = false;

  @override
  void dispose(){
    nameCtrl.dispose();
    emailCtrl.dispose();
    phoneCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  Future<void> register() async{
    if(!formKey.currentState!.validate()){
      return;
    }
    setState(() {
      isLoading = true;
    });

    try{
      await AuthService().register(nameCtrl.text.trim(), emailCtrl.text.trim(),
          phoneCtrl.text.trim(), passCtrl.text);
      if(!mounted) return;
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context){
        return const OpportunityFeedScreen();
      }), (route) => false);
    }
    on FirebaseException catch(e){
      if(!mounted) return;
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message ?? 'Registration Failed')));
    }
  }

  @override
  Widget build(BuildContext context)
  {
    Column column = Column(children: [
      CustomTextField(controller: nameCtrl, label: 'Name', icon: Icons.person,validator: Validators.required),
      
      CustomTextField(controller: emailCtrl, label: 'Email', icon: Icons.email,validator: Validators.email),
      
      CustomTextField(controller: phoneCtrl, label: 'Phone', icon: Icons.phone,validator: Validators.phone),
      
      CustomTextField(controller: passCtrl, label: 'Password', icon: Icons.lock,validator: Validators.password),
      
      const SizedBox(height: 15),
      
      isLoading ? const LoadingWidget() : ElevatedButton(onPressed: register, child: const Text('Register')),
    ]);

    Form form = Form(key: formKey,child: column);

    SingleChildScrollView scrollView = SingleChildScrollView(padding: const EdgeInsets.all(25),child: form);
    
    Scaffold scaffold = Scaffold(appBar: AppBar(title: const Text('Candidate Registration')),body: scrollView);

    return scaffold;
  }
}
