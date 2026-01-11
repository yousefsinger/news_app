
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:news_appp/providers/app_language_provider.dart';
import 'package:news_appp/providers/app_theme_provider.dart';
import 'package:news_appp/ui/home/home_screen.dart';
import 'package:news_appp/ui/home/search/search_widget.dart';
import 'package:news_appp/utils/app_theme.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

import 'di/di_injectable.dart';
import 'models/NewsResponse.dart';
import 'models/SourceResponse.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  var directory = await getApplicationDocumentsDirectory();
  Hive.init(directory.path);
  Hive.registerAdapter(NewsResponseAdapter());
  Hive.registerAdapter(NewsAdapter());
  Hive.registerAdapter(SourceAdapter());
  configureDependencies();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppLanguageProvider()),
        ChangeNotifierProvider(create: (_) => AppThemeProvider()),
      ],
      builder: (context, child) {
        return const NewsApp();
      },
    ),
  );
}
class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    var languageProvider =Provider.of<AppLanguageProvider>(context);
    var themeProvider =Provider.of<AppThemeProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: HomeScreen.routeName,
      routes: {
        HomeScreen.routeName :(context) =>HomeScreen(),
        SearchWidget.routeName :(context) =>SearchWidget(),
      },
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode:themeProvider.appTheme,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale(languageProvider.appLanguage),
    );
  }
}
