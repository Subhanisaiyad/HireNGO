import 'package:flutter/material.dart';

import '../core/widgets/loading_widget.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import 'auth/login_screen.dart';
import 'dashboards/admin_dashboard.dart';
import 'dashboards/candidate_dashboard.dart';
import 'dashboards/recruiter_dashboard.dart';
import '../core/widgets/error_message.dart';

class RoleRouter extends StatefulWidget
{
  const RoleRouter({super.key});

  @override
  State<RoleRouter> createState() {
    return _RoleRouterState();
  }
}

class _RoleRouterState extends State<RoleRouter>
{
  late Future<UserModel> profile;

  @override
  void initState(){
    super.initState();
    profile = AuthService().getProfile();
  }

  Widget buildMessage(String message)
  {
    Column column = Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text(message),
      const SizedBox(height: 15),
      ElevatedButton(onPressed: (){
        setState(() { profile = AuthService().getProfile(); });
      }, child: const Text('Retry')),
      TextButton(onPressed: () async{
        await AuthService().logout();
        if(!mounted) return;
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){
          return const LoginScreen();
        }));
      }, child: const Text('Logout')),
    ]);

    return Scaffold(body: Center(child: column));
  }

  @override
  Widget build(BuildContext context)
  {
   return FutureBuilder<UserModel>(future: profile, builder: (context,snapshot){
     if(snapshot.connectionState != ConnectionState.done){
       return const Scaffold(body: LoadingWidget());
     }
     if(snapshot.hasError){
       return buildMessage(ErrorMessage.from(snapshot.error!));
     }

     if(snapshot.data!.status != 'active'){
       return buildMessage('Your account is disabled');
     }

     String role = snapshot.data!.role;

     if(role == 'admin'){
        return const AdminDashboard();
     }
     if(role == 'recruiter'){
       return const RecruiterDashboard();
     }
     return const CandidateDashboard();
   });
  }
}
