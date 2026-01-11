import 'package:flutter/material.dart';
import 'package:news_appp/utils/app_colors.dart';
import 'package:news_appp/utils/app_styles.dart';

class DrawerItemWedgit extends StatelessWidget {
   DrawerItemWedgit({super.key, required this.text,required this.icon});
String icon;
String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Row(
        children: [
          ImageIcon(AssetImage(icon),color: AppColors.whiteColor,),
          SizedBox(width: MediaQuery.of(context).size.width *0.03,),
          Text(text,style: AppStyles.bold20White,)
        ],
      ),
    );
  }
}
