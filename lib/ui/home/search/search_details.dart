import 'package:flutter/material.dart';
import 'package:news_appp/di/di_injectable.dart';
import 'package:provider/provider.dart';

import '../../../utils/app_colors.dart';
import '../news/news_item.dart';
import 'search_details_view_model.dart';

class SearchDetails extends StatefulWidget {
  final String query;

  const SearchDetails({super.key, required this.query});

  @override
  State<SearchDetails> createState() => _SearchDetailsState();
}

class _SearchDetailsState extends State<SearchDetails> {
   SearchDetailsViewModel viewModel =getIt<SearchDetailsViewModel>();
  @override
  void initState() {
    super.initState();
    if (widget.query.trim().isEmpty) {
      viewModel.getGeneralNews();
    } else {
      viewModel.getSearchNews(widget.query.trim());
    }
  }

  @override
  void didUpdateWidget(covariant SearchDetails oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.query != widget.query) {
      if (widget.query.trim().isEmpty) {
        viewModel.getGeneralNews();
      } else {
        viewModel.getSearchNews(widget.query.trim());
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => viewModel,
      child: Consumer<SearchDetailsViewModel>(
        builder: (context, viewModel, child) {
          final isGeneral = widget.query.trim().isEmpty;
          final list = isGeneral
              ? viewModel.generalNewsList
              : viewModel.newsList;
          if (viewModel.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(viewModel.errorMessage!,
                      style: Theme.of(context).textTheme.headlineLarge),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      if (isGeneral) {
                        viewModel.getGeneralNews();
                      } else {
                        viewModel.getSearchNews(widget.query.trim());
                      }
                    },
                    child: Text("Try Again",
                        style: Theme.of(context).textTheme.headlineLarge),
                  ),
                ],
              ),
            );
          }
          if (list == null) {
            return Center(
              child: CircularProgressIndicator(color: AppColors.grayColor),
            );
          }
          if (list.isEmpty) {
            return const Center(child: Text("No results found"));
          }
          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (_, index) {
              return NewsItem(news: list[index]);
            },
          );
        },
      ),
    );
  }
}


