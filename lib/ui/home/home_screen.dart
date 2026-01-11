import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:news_appp/models/category_model.dart';
import 'package:news_appp/ui/home/category/category_fragment.dart';
import 'package:news_appp/ui/home/drawer/drawer_wedgit.dart';
import 'package:news_appp/ui/home/search/search_widget.dart';
import 'package:news_appp/utils/app_colors.dart';

import 'category/category_details.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = 'home_screen';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
            selectedCategory == null
                ? AppLocalizations.of(context)!.home
                : selectedCategory!.title,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          actions: [
            IconButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, SearchWidget.routeName);
                },
                icon: Icon(
                  Icons.search,
                  color: Theme.of(context).indicatorColor,
                ))
          ],
        ),
        drawer: Drawer(
          backgroundColor: AppColors.blackColor,
          child: DrawerWedgit(
            onDrawerItemClicked: onDrawerItemClicked,
          ),
        ),
        body: selectedCategory == null
            ? CategoryFragment(
                onViewAllClicked: onViewAllClicked,
              )
            : CategoryDetails(
                categoryModel: selectedCategory!,
              ));
  }

  CategoryModel? selectedCategory;

  void onViewAllClicked(CategoryModel newSelectCategory) {
    selectedCategory = newSelectCategory;
    setState(() {});
  }

  onDrawerItemClicked() {
    selectedCategory = null;
    Navigator.pop(context);
    setState(() {});
  }
}
