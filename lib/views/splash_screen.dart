import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/splash_controller.dart';
import '../core/theme/app_colors.dart';

import 'welcome_screen.dart';
import 'opportunity_feed_screen.dart';
import 'role_router.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState(){
    return _SplashScreenState();
  }
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController animationController;

  late Animation<double> fadeAnimation;

  @override
  void initState() {
    super.initState();


    animationController =
        AnimationController(vsync: this, duration: const Duration(seconds: 3));

    fadeAnimation = Tween<double>(begin: 0.0, end: 1.0)
        .animate(
        CurvedAnimation(parent: animationController, curve: Curves.easeIn));

    animationController.forward();

    WidgetsBinding.instance.addPostFrameCallback((callback){
      initializeApp();
    });
  }

  Future<void> initializeApp() async{

    SplashController splashController = Provider.of<SplashController>(context,listen: false);

    await splashController.initialize();

    await Future.delayed(const Duration(seconds: 4));
    if(!mounted){
      return;
    }

    if(splashController.isLoggedIn){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){
        return const RoleRouter();
      }));
    }
    else{
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){
        return const WelcomeScreen();
      }));
    }
  }


  @override
    void dispose() {
      animationController.dispose();
      super.dispose();
    }

    @override
    Widget build(BuildContext context) {
      Image logoImage = Image.asset(
        'assets/images/hirengo_logo.png',
        width: 250,
        height: 250,
        fit: BoxFit.contain,
      );

      Text appName = const Text('Your Work. Their Hope.',
          style: TextStyle(fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppColors.white));

      Column logoColumn = Column(mainAxisAlignment: MainAxisAlignment.center,
          children: [logoImage, const SizedBox(height: 15), appName]);

      FadeTransition fadeTransition = FadeTransition(
        opacity: fadeAnimation, child: logoColumn,);

      Center center = Center(child: fadeTransition);

      Scaffold scaffold = Scaffold(
          backgroundColor: AppColors.primary, body: center);

      return scaffold;
    }
  }
