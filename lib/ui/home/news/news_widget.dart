import 'package:flutter/material.dart';
import 'package:news_appp/di/di_injectable.dart';
import 'package:news_appp/models/SourceResponse.dart';
import 'package:news_appp/ui/home/news/news_item.dart';
import 'package:news_appp/utils/app_colors.dart';
import 'package:provider/provider.dart';

import 'news_widget_view_model.dart';

class NewsWidget extends StatefulWidget {
  NewsWidget({super.key, required this.source});

  Source source;

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    viewModel.getNews(widget.source.id??'');
  }
  @override
  void didUpdateWidget(covariant NewsWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.source.id != oldWidget.source.id) {
      context.read<NewsWidgetViewModel>()
          .getNews(widget.source.id ?? '');
    }
  }
  NewsWidgetViewModel viewModel = getIt<NewsWidgetViewModel>();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (context) => viewModel,
        child:
            Consumer<NewsWidgetViewModel>(builder: (context, viewModel, child) {
          if (viewModel.errorMessage != null) {
            return Center(
              child: Column(
                children: [
                  Text(
                    viewModel.errorMessage!,
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  ElevatedButton(
                    onPressed: () {
                      viewModel.getNews(widget.source.id!);
                    },
                    child: Text(
                      'Try Again',
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                  )
                ],
              ),
            );
          } else if (viewModel.newsList == null) {
            return Center(
              child: CircularProgressIndicator(
                color: AppColors.grayColor,
              ),
            );
          } else {
            return ListView.builder(
              itemCount: viewModel.newsList!.length,
              itemBuilder: (context, index) {
                return NewsItem(news: viewModel.newsList![index]);
              },
            );
          }
        }));
  }
}
