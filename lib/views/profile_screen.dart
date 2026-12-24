import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:hirengo/core/widgets/custom_text_field.dart';

import '../core/widgets/custom_list.dart';
import '../core/widgets/loading_widget.dart';
import '../core/widgets/validators.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../../core/widgets/error_message.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() {
    return _ProfileScreenState();
  }
}

class _ProfileScreenState extends State<ProfileScreen> 
{
  final GlobalKey<FormState> foemKey = GlobalKey<FormState>();
  TextEditingController nameCtrl = TextEditingController();
  TextEditingController phoneCtrl = TextEditingController();
  bool isLoading = true;
  bool isLoaded = false;
  
  @override
  void initState(){
    super.initState();
    loadProfile();
  }
  
  @override
  void dispose(){
    nameCtrl.dispose();
    phoneCtrl.dispose();
    super.dispose();
  }
  
  void showMessage(String message){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> loadProfile() async{
    try{
      UserModel user = await AuthService().getProfile();
      if(!mounted) return;
      nameCtrl.text = user.name;
      phoneCtrl.text = user.phone;
      isLoaded = true;
    }
    on FirebaseException catch(e){
      if(!mounted) return;
      showMessage(ErrorMessage.from(e));
    }
    setState(() {
      isLoading = false;
    });
  }

  Future<void> saveProfile() async{
    if(!foemKey.currentState!.validate()){
      return;
    }
    try{
      await AuthService().updateProfile(nameCtrl.text.trim(), phoneCtrl.text.trim());
      if(!mounted) return;
      showMessage('Profile Updated');
    }
    on FirebaseException catch(e){
      if(!mounted) return;
      showMessage(ErrorMessage.from(e));
    }
  }
  
  @override
  Widget build(BuildContext context)
  {
    Column column = Column(children: [
      CustomTextField(controller: nameCtrl, label: 'Name', icon: Icons.person,validator: Validators.required),

      CustomTextField(controller: phoneCtrl, label: 'Phone', icon: Icons.phone,validator: Validators.phone),

      const SizedBox(height: 15),

      ElevatedButton(onPressed: isLoaded ? saveProfile : null, child: const Text('Save')),
    ]);

    Form form = Form(key: foemKey,child: column);

    Scaffold scaffold = Scaffold(appBar: AppBar(title: const Text('Edit Profile')),
      body: isLoading ? const LoadingWidget()
        : SingleChildScrollView(padding: const EdgeInsets.all(25),child: form));

    return scaffold;
  }
}
