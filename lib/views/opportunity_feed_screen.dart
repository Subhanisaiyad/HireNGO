import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';


class OpportunityFeedScreen extends StatelessWidget {
  const OpportunityFeedScreen({super.key});


  @override
  Widget build(BuildContext context)
  {
    AppBar appBar = AppBar(title: const Text("Opportunity Feed"));

    Text screentxt = const Text("Welcome to HireNGo Opportunity Feed",textAlign: TextAlign.center,
      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold,color: AppColors.primary));

    Center center = Center(child: screentxt,);

    Scaffold scaffold = Scaffold(appBar: appBar,body: center);

    return scaffold;
  }
}
