import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/constants/app_colors.dart';
import '../home/home_screen.dart';


class SplashScreen extends StatefulWidget {

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}



class _SplashScreenState extends State<SplashScreen> {


  @override
  void initState() {
    super.initState();


    Timer(
      const Duration(seconds: 3),
          (){
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const HomeScreen(),
          ),
        );
      },
    );

  }



  @override
  Widget build(BuildContext context) {


    return Scaffold(

      body: Container(

        decoration: const BoxDecoration(

          gradient: LinearGradient(

            colors: [

              AppColors.primary,

              AppColors.secondary,

            ],

          ),

        ),


        child: Center(

          child: Column(

            mainAxisAlignment:
            MainAxisAlignment.center,


            children: [


              const Icon(

                Icons.auto_stories_rounded,

                size:90,

                color:Colors.white,

              )
                  .animate()
                  .scale(),



              const SizedBox(height:20),


              const Text(

                "FlashMind",

                style: TextStyle(

                  color:Colors.white,

                  fontSize:38,

                  fontWeight:FontWeight.bold,

                ),

              )
                  .animate()
                  .fadeIn(),

            ],

          ),

        ),

      ),

    );

  }

}