import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';

import 'core/theme/app_theme.dart';
import 'controllers/splash_controller.dart';
import 'views/splash_screen.dart';

void main() async{

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const HireNGOApp());
}

class HireNGOApp extends StatelessWidget {
  const HireNGOApp({super.key});

  @override
  Widget build(BuildContext context)
  {
    ChangeNotifierProvider<SplashController> splashProvider = ChangeNotifierProvider<SplashController>(
      create: (context) => SplashController(),
    );

    ThemeData appTheme = AppTheme.lightTheme;

    MaterialApp materialApp = MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "HireNGO",
      theme: appTheme,
      home: const SplashScreen(),
    );

    MultiProvider multiProvider = MultiProvider(providers: [splashProvider], child: materialApp);

    return multiProvider;
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context)
  {
    AppBar appBar = AppBar(title: const Text("HireNGO"));

    Text welcometxt = Text("Welcome To HireNGO",style: TextStyle(fontSize: 24,fontWeight: FontWeight.bold));

    Center center = Center(child: welcometxt);

    Scaffold scaffold = Scaffold(appBar: appBar,body: center);

    return scaffold;
  }
}



