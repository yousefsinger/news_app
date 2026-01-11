import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/app_language_provider.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';

class DrawerItem extends StatelessWidget {
   DrawerItem({super.key,required this.text});
String text;
  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanguageProvider>(context);

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.symmetric(vertical:height *0.02,horizontal: width *0.02),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.whiteColor ,width: 2)
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(text,style: AppStyles.medium20White,),
          Icon(Icons.arrow_drop_down_outlined,size: 25,color: AppColors.whiteColor,)

        ],
      ),
    );
  }
}
