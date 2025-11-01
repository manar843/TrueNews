import 'package:flutter/material.dart';
import 'package:news_app/model/category_model.dart';
import 'package:news_app/model/sourceResponse.dart';
import 'package:news_app/views/category/category_fragment.dart';

import 'Drawer/drawer.dart';
import 'category/catagory_details.dart';


class HomeScreen extends StatefulWidget {
 static const  String routeName='home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
     return Scaffold(
      appBar: AppBar( title: Text('Home',
          style:  Theme.of(context).textTheme.labelLarge),),
      drawer: DrawerHome(),
     body:
     selectedCategory==null?
     CategoryFragment(onViewAll: onViewAll,):
       CategoryDetails(categoryModel: selectedCategory!,),

    );
  }

 CategoryModel? selectedCategory;

 void onViewAll(CategoryModel newSelectedCategory){
   selectedCategory=newSelectedCategory;
   setState(() {
   });
 }
}

