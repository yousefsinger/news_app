import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:news_appp/ui/home/drawer/drawer_item.dart';
import 'package:news_appp/ui/home/drawer/drawer_item_wedgit.dart';
import 'package:news_appp/ui/wedgits/language_bottom_sheet.dart';
import 'package:news_appp/ui/wedgits/theme_bottom_sheet.dart';
import 'package:news_appp/utils/app_colors.dart';
import 'package:news_appp/utils/app_styles.dart';
import 'package:provider/provider.dart';
import '../../../providers/app_language_provider.dart';
import '../../../providers/app_theme_provider.dart';
import '../../../utils/asset_manager.dart';

class DrawerWedgit extends StatefulWidget {
   DrawerWedgit({super.key, required this.onDrawerItemClicked});
  Function onDrawerItemClicked ;

  @override
  State<DrawerWedgit> createState() => _DrawerWedgitState();
}

class _DrawerWedgitState extends State<DrawerWedgit> {
  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    var themeProvider = Provider.of<AppThemeProvider>(context);

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical: height * 0.08),
          color: AppColors.whiteColor,
          height: height * 0.2,
          width: double.infinity,
          child: Text(
            'News App',
            style: AppStyles.bold24black,
            textAlign: TextAlign.center,
          ),
        ),
        InkWell(onTap: (){
          widget.onDrawerItemClicked();
        },
            child: DrawerItemWedgit(text: AppLocalizations.of(context)!.go_to_home, icon: AssetManager.homeIconImage)),
        Divider(
          color: AppColors.whiteColor,
          indent: width * 0.03,
          endIndent: width * 0.04,
          thickness: 2,
        ),
        DrawerItemWedgit(text:AppLocalizations.of(context)!.them, icon: AssetManager.themeIconImage),
        InkWell(
            onTap: () {
              showThemeBottomSheet();
            },
            child: DrawerItem(
                text: themeProvider.appTheme == ThemeMode.dark
                    ? AppLocalizations.of(context)!.dark
                    : AppLocalizations.of(context)!.light)),
        Divider(
            color: AppColors.whiteColor,
            indent: width * 0.03,
            endIndent: width * 0.04,
            thickness: 2),
        DrawerItemWedgit(
            text:AppLocalizations.of(context)!.language, icon: AssetManager.languageIconImage),
        InkWell(
            onTap: () {
              showLanguageBottomSheet();
            },
            child: DrawerItem(
                text: languageProvider.appLanguage == 'en'
                    ? AppLocalizations.of(context)!.english
                    : AppLocalizations.of(context)!.arabic)),
      ],
    );
  }

  void showLanguageBottomSheet() {
    showModalBottomSheet(
        context: context, builder: (context) => LanguageBottomSheet());

  }

  void showThemeBottomSheet() {
    showModalBottomSheet(
        context: context, builder: (context) => ThemeBottomSheet());
  }
}
