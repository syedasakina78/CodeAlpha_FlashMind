import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'data/services/storage_keys.dart';

import 'providers/flashcard_provider.dart';
import 'providers/progress_provider.dart';
import 'providers/theme_provider.dart';

import 'screens/splash/splash_screen.dart';


Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();


  await Hive.initFlutter();


  await Hive.openBox(
    StorageKeys.flashcardsBox,
  );


  await Hive.openBox(
    StorageKeys.progressBox,
  );


  runApp(
    const FlashMindApp(),
  );

}



class FlashMindApp extends StatelessWidget {

  const FlashMindApp({super.key});


  @override
  Widget build(BuildContext context) {


    return MultiProvider(

      providers: [


        ChangeNotifierProvider(

          create: (_) =>
          FlashcardProvider()
            ..loadFlashcards(),

        ),


        ChangeNotifierProvider(

          create: (_) =>
              ProgressProvider(),

        ),


        ChangeNotifierProvider(

          create: (_) =>
              ThemeProvider(),

        ),


      ],



      child: MaterialApp(

        debugShowCheckedModeBanner:false,


        title:"FlashMind",


        theme:
        AppTheme.lightTheme,


        home:
        const SplashScreen(),


      ),

    );

  }

}