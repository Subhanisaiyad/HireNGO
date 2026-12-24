import 'package:flutter/material.dart';

import 'dashboard_layout.dart';

class RecruiterDashboard extends StatelessWidget
{
  const RecruiterDashboard({super.key});

  @override
  Widget build(BuildContext context)
  {
    return const DashboardLayout(title: 'NGO Recruiter', menuItems: {
      'My Opportunities' : 'No Opportunities Posted Yet',
      'Applications' : 'No Application Received Yet',
    });
  }
}
