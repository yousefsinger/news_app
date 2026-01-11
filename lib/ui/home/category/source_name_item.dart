import 'package:flutter/material.dart';
import 'package:news_appp/models/SourceResponse.dart';

class SourceNameItem extends StatelessWidget {
   SourceNameItem({super.key, required this.source ,required this.isSelected});
Source source ;
bool isSelected;
  @override
  Widget build(BuildContext context) {
    return Text(source.name ??'',
      style: isSelected ? Theme.of(context).textTheme.labelLarge:Theme.of(context).textTheme.labelMedium,
    );
  }
}
