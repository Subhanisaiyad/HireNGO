import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import 'opportunity_feed_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState(){
    return _WelcomeScreenState();
  }
}

class _WelcomeScreenState extends State<WelcomeScreen>
{
  PageController pageController = PageController();

  int currentPage = 0;

  final List<Map<String, dynamic>> welcomeSlides = [
    {
      'icon': Icons.work_outline,
      'title': 'Social Impact Jobs',
      'description': 'Find meaningful jobs and build your career while making a positive difference in society,',
    },
    {
      'icon': Icons.volunteer_activism,
      'title': 'Volunteer Gigs',
      'description': 'Explore volunteer opportunities and contribute your skills to help people in need.'
    },
    {
      'icon': Icons.people_outline,
      'title': 'NGO Connects',
      'description': 'Connect with NGO and become part of a community working towards a better world.'
    }
  ];

  @override
  void dispose(){
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    PageView pageView = PageView.builder(controller: pageController,itemCount: welcomeSlides.length,

      onPageChanged: (int page){
        setState(() {
          currentPage = page;
        });
      },

      itemBuilder: (context,index){
        Map<String, dynamic> slide = welcomeSlides[index];

        Icon illustrationIcon = Icon(slide['icon'],size: 110,color: AppColors.primary);

        Text slideTitle = Text(slide['title'],textAlign: TextAlign.center,style: const
          TextStyle(fontSize: 26,fontWeight: FontWeight.bold,color: AppColors.primary));

        Text slideDescription = Text(slide['description'],textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 16, color: AppColors.grey));

        Column slideContent = Column(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            illustrationIcon,const SizedBox(height: 40),
            slideTitle,const SizedBox(height: 15),
            slideDescription
          ]);

        return Padding(padding: const EdgeInsets.symmetric(horizontal: 30), child: slideContent);
      }
    );

    Column bodyColumn = Column(children: [
      Expanded(child: pageView),
      const SizedBox(height: 20),

      Row(mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(welcomeSlides.length,
            (index){
              return AnimatedContainer(duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              height: 8,
              width: currentPage == index ? 25 : 8,
              decoration: BoxDecoration(
                color: currentPage == index
                    ? AppColors.primary
                    : AppColors.grey,
                borderRadius: BorderRadius.circular(10),
              ),
              );
            }),
      ),

      const SizedBox(height: 30),

      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(onPressed:() {
              Navigator.pushReplacement(context,MaterialPageRoute(builder: (context){
                return const OpportunityFeedScreen();
              }));
            },child: const Text('Skip')),

            ElevatedButton(onPressed: (){
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){
                return const OpportunityFeedScreen();
              }));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.white,
            ),
                child: const Text('Get Started')
            )
          ],),
      ),
      const SizedBox(height: 25)
    ],
    );

    Scaffold scaffold = Scaffold(backgroundColor: AppColors.cream, body: SafeArea(child: bodyColumn));

    return scaffold;
  }
}
