import 'package:flutter/material.dart';

import 'dashboard_layout.dart';

class CandidateDashboard extends StatelessWidget
{
  const CandidateDashboard({super.key});

  @override
  Widget build(BuildContext context)
  {
    return const DashboardLayout(title: 'Candidate', menuItems: {
      'Opportunity Feed' : 'No Opportunities Yet',
      'My Applications' : 'You Have Not Applied Yet'
    });
  }
}
