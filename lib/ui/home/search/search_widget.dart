import 'package:flutter/material.dart';
import 'package:news_appp/ui/home/home_screen.dart';
import 'package:news_appp/ui/home/search/search_details.dart';

class SearchWidget extends StatefulWidget {
  static const String routeName = 'search_widget';

  const SearchWidget({super.key});

  @override
  State<SearchWidget> createState() => _SearchWidgetState();
}

class _SearchWidgetState extends State<SearchWidget> {
  TextEditingController controller = TextEditingController();
  String query = "";

  @override
  void initState() {
    super.initState();

    // Listen to typing
    controller.addListener(() {
      setState(() {
        query = controller.text.trim();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.025, vertical: height *0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: controller,
              cursorColor: Theme.of(context).indicatorColor,
              decoration: InputDecoration(
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide:
                  BorderSide(color: Theme.of(context).indicatorColor),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide:
                  BorderSide(color: Theme.of(context).indicatorColor),
                ),
                hintText: 'Search',
                hintStyle: Theme.of(context).textTheme.headlineMedium,
                prefixIcon: Icon(
                  Icons.search,
                  color: Theme.of(context).indicatorColor,
                ),
                suffixIcon: IconButton(
                  onPressed: () {
                    if (query.trim().isEmpty) {
                      Navigator.pushReplacementNamed(context, HomeScreen.routeName);
                    } else {
                      controller.clear();
                      setState(() {
                        query = "";
                      });
                    }
                  },
                  icon: Icon(
                    Icons.close,
                    color: Theme.of(context).indicatorColor,
                  ),
                ),

              ),
            ),
            Expanded(
              child: SearchDetails(query: query),
            ),
          ],
        ),
      ),
    );
  }
}
