import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/splash_controller.dart';
import '../core/theme/app_colors.dart';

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
      SplashController splashController = Provider.of<SplashController>(context,listen: false);

      splashController.initialize();
    });
  }

    @override
    void dispose() {
      animationController.dispose();
      super.dispose();
    }

    @override
    Widget build(BuildContext context) {
      Icon logoIcon = const Icon(
        Icons.volunteer_activism,
        size: 90,
        color: AppColors.emerald,
      );

      Text appName = const Text('HireNGO',
          style: TextStyle(fontSize: 32,
              fontWeight: FontWeight.bold,
              color: AppColors.white));

      Column logoColumn = Column(mainAxisAlignment: MainAxisAlignment.center,
          children: [logoIcon, const SizedBox(height: 15), appName]);

      FadeTransition fadeTransition = FadeTransition(
        opacity: fadeAnimation, child: logoColumn,);

      Center center = Center(child: fadeTransition);

      Scaffold scaffold = Scaffold(
          backgroundColor: AppColors.primary, body: center);

      return scaffold;
    }
  }
