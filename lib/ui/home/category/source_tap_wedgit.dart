import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:news_appp/models/SourceResponse.dart';
import 'package:news_appp/ui/home/category/source_name_item.dart';
import 'package:news_appp/ui/home/news/news_widget.dart';
import 'package:news_appp/utils/app_colors.dart';
import 'package:news_appp/di/di_injectable.dart';
import 'package:news_appp/ui/home/news/news_widget_view_model.dart';

class SourceTapWedgit extends StatefulWidget {
  SourceTapWedgit({super.key, required this.sourcesList});

  List<Source> sourcesList;

  @override
  State<SourceTapWedgit> createState() => _SourceTapWedgitState();
}

class _SourceTapWedgitState extends State<SourceTapWedgit> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: widget.sourcesList.length,
      child: Column(
        children: [
          TabBar(
            isScrollable: true,
            onTap: (index) {
              setState(() {
                selectedIndex = index;
              });
            },
            tabAlignment: TabAlignment.start,
            indicatorColor: Theme.of(context).indicatorColor,
            dividerColor: AppColors.transparentColor,
            tabs: widget.sourcesList.map((source) {
              return SourceNameItem(
                source: source,
                isSelected:
                selectedIndex == widget.sourcesList.indexOf(source),
              );
            }).toList(),
          ),

          /// ✅ الحل هنا
          Expanded(
            child: ChangeNotifierProvider(
              key: ValueKey(widget.sourcesList[selectedIndex].id),
              create: (_) => getIt<NewsWidgetViewModel>(),
              child: NewsWidget(
                source: widget.sourcesList[selectedIndex],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
