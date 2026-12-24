import 'package:flutter/material.dart';

import 'dashboard_layout.dart';
import 'user_list_view.dart';

class AdminDashboard extends StatelessWidget
{
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context)
  {
    return const DashboardLayout(title: 'Admin', firstPage: UserListView(),menuItems: {
      'User': 'No Users to Show',
      'Reports' : 'No Reports Yet',
    });
  }
}
