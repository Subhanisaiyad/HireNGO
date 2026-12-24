import 'package:flutter/material.dart';

import '../../core/widgets/custom_list.dart';
import '../../core/widgets/loading_widget.dart';
import '../../models/user_model.dart';
import '../../services/auth_service.dart';

class UserListView extends StatefulWidget {
  const UserListView({super.key});

  @override
  State<UserListView> createState(){
    return  _UserListViewState();
  }
}

class _UserListViewState extends State<UserListView>
{
  late Stream<List<UserModel>> userStream;
  String search ='';

  @override
  void initState(){
    super.initState();
    userStream = AuthService().getUsers();
  }

  Future<void> changeStatus(UserModel user, bool isActive) async{
    try{
      await AuthService().updateStatus(user.uid, isActive ? 'active' : 'disabled');
    }
    catch(e){
      if(!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Could Not Change Status')));
    }
  }
  @override
  Widget build(BuildContext context)
  {
    TextField searchField = TextField(
      decoration:  const InputDecoration(labelText: 'Search Name or Email', prefixIcon: Icon(Icons.search)),
      onChanged: (value){
        setState(() {
          search = value.trim().toLowerCase();
        });
      }
    );

    StreamBuilder<List<UserModel>> userList = StreamBuilder<List<UserModel>>(stream: userStream,
        builder: (context, snapshot){
          if(snapshot.hasError){
            return const Center(child: Text('Could Not Load Users'));
          }
          if(!snapshot.hasData){
            return const LoadingWidget();
          }

          List<UserModel> users =snapshot.data!.where((user) =>
            user.name.toLowerCase().contains(search) || user.email.toLowerCase().contains(search)).toList();

          return CustomList(itemCount: users.length,  emptyMessage: 'No Users Found',
            itemBuilder: (context, index){
              UserModel user = users[index];
              
              return ListTile(title: Text(user.name),
                subtitle: Text('${user.email}\n${user.role} | ${user.status}'),
                trailing:  Switch(value: user.status == 'active',
                    onChanged: user.role == 'admin' ? null : (value) => changeStatus(user, value)));
            });
        });

    Column column = Column(children: [
      Padding(padding: const EdgeInsets.all(12), child: searchField),
      Expanded(child: userList)
    ]);

    return column;
  }
}
