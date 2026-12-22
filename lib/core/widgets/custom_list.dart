import 'package:flutter/material.dart';

class CustomList  extends StatelessWidget{
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final String emptyMessage;

  const CustomList({super.key, required this.itemCount, required this.itemBuilder,
    required this.emptyMessage});

  @override
  Widget build(BuildContext context)
  {
    if(itemCount == 0){
      return Center(child: Text(emptyMessage));
    }

    ListView listView = ListView.builder(itemBuilder: itemBuilder,itemCount: itemCount);

    return listView;
  }
}