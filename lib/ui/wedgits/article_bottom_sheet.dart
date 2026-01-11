import 'package:flutter/material.dart';
import 'package:news_appp/models/NewsResponse.dart';
import 'package:news_appp/utils/app_styles.dart';
import 'package:provider/provider.dart';

import '../../providers/app_theme_provider.dart';
import '../news_web_view.dart';
class ArticleBottomSheet extends StatelessWidget {
  ArticleBottomSheet({super.key, required this.news});

  News news;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery
        .of(context)
        .size
        .height;
    var width = MediaQuery
        .of(context)
        .size
        .width;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    return Container(
        color: Theme
            .of(context)
            .indicatorColor,
        padding: EdgeInsets.symmetric(
            horizontal: width * 0.02, vertical: height * 0.01),
        child: SingleChildScrollView(
          child: Column(
              children: [
          ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.network(news.urlToImage ?? ''),
        ),
        SizedBox(
          height: height * 0.02,
        ),
        Text(
          news.description ?? news.content ?? 'dvf ',
          style: themeProvider.appTheme == ThemeMode.dark
              ? AppStyles.medium20Black
              : AppStyles.medium20White,
        ),
        SizedBox(
          height: height * 0.02,
        ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).primaryColor,
                      padding: EdgeInsets.symmetric(vertical: height * 0.02),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => NewsWebView(
                            url: news.url ?? '',
                          ),
                        ),
                      );
                    },

                    child: Text(
                      'View Full Article',
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  ),
                ),

              ],
    ),
    ),
    );
  }
}
