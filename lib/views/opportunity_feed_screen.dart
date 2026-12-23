import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import '../services/auth_service.dart';
import 'auth/login_screen.dart';
import 'profile_screen.dart';

class OpportunityFeedScreen extends StatelessWidget {
  const OpportunityFeedScreen({super.key});


  @override
  Widget build(BuildContext context)
  {
    AppBar appBar = AppBar(title: const Text("Opportunity Feed"), actions: [
      IconButton(icon: const Icon(Icons.person), onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context){
          return const ProfileScreen();
        }));
      }),
      IconButton(icon: const Icon(Icons.logout), onPressed: () async{
        await AuthService().logout();
        if(!context.mounted) return;
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context){
          return const LoginScreen();
        }), (route) => false);
      }),
    ]);

    Text screentxt = const Text("Welcome to HireNGo Opportunity Feed",textAlign: TextAlign.center,
      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold,color: AppColors.primary));

    Center center = Center(child: screentxt,);


    Scaffold scaffold = Scaffold(appBar: appBar,body: center);

    return scaffold;
  }
}
