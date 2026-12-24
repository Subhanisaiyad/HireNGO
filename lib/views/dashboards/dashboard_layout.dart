import 'package:flutter/material.dart';

import '../../core/widgets/custom_list.dart';
import '../../services/auth_service.dart';
import '../auth/login_screen.dart';
import '../profile_screen.dart';

class DashboardLayout extends StatefulWidget
{
  final String title;
  final Map<String, String> menuItems;
  final Widget? firstPage;

  const DashboardLayout({super.key, required this.title, required this.menuItems, this.firstPage});

  @override
  State<DashboardLayout> createState() {
    return _DashboardLayoutState();
  }
}

class _DashboardLayoutState extends State<DashboardLayout> 
{
  int selectedIndex = 0;
  
  Future<void> logout() async{
    await AuthService().logout();
    if(!mounted) return;
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context){
      return const LoginScreen();
    }), (route) => false);
  }
  
  @override
  Widget build(BuildContext context) 
  {
    List<String> names = widget.menuItems.keys.toList();
    
    ListView menu = ListView(children: [
      DrawerHeader(child: Text(widget.title, style: const TextStyle(fontSize: 22))),
      for(int i = 0; i < names.length; i++)
        ListTile(title: Text(names[i]),selected: selectedIndex == i, onTap: (){
          Navigator.pop(context);
          setState(() {
            selectedIndex = i;
          });
        }),

      const Divider(),
      ListTile(leading: const Icon(Icons.person),title: const Text('Profile'),onTap: (){
        Navigator.pop(context);
        Navigator.push(context, MaterialPageRoute(builder: (context){
          return const ProfileScreen();
        }));
      }),
      ListTile(leading: const Icon(Icons.logout),title: const Text('Logout'),onTap: logout),
    ]);
    
    CustomList list = CustomList(itemCount: 0, emptyMessage: widget.menuItems[names[selectedIndex]]!,
        itemBuilder: (context, index) => const SizedBox());

    Scaffold scaffold = Scaffold(appBar: AppBar(title:  Text(names[selectedIndex])),
        drawer: Drawer(child: menu),
        body: selectedIndex == 0 && widget.firstPage != null ? widget.firstPage : list);

    return scaffold;
  }
}


