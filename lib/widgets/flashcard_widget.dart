import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_sizes.dart';


class FlashcardWidget extends StatelessWidget {

  final String question;
  final String answer;
  final bool showAnswer;
  final VoidCallback onTap;


  const FlashcardWidget({
    super.key,
    required this.question,
    required this.answer,
    required this.showAnswer,
    required this.onTap,
  });


  @override
  Widget build(BuildContext context) {

    return GestureDetector(

      onTap: onTap,

      child: AnimatedContainer(

        duration: const Duration(
          milliseconds: 300,
        ),

        height: AppSizes.flashCardHeight,

        width: double.infinity,


        padding: const EdgeInsets.all(
          AppSizes.lg,
        ),


        decoration: BoxDecoration(

          color: AppColors.surface,

          borderRadius:
          BorderRadius.circular(
            AppSizes.radiusXL,
          ),


          boxShadow: const [

            BoxShadow(

              color: AppColors.shadow,

              blurRadius: 20,

              offset: Offset(0,10),

            )

          ],

        ),



        child: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,


          children: [


            Icon(

              showAnswer
                  ? Icons.lightbulb
                  : Icons.help_outline,

              size: 40,

              color: AppColors.primary,

            ),


            const SizedBox(height:20),



            Text(

              showAnswer
                  ? answer
                  : question,


              textAlign:
              TextAlign.center,


              style: const TextStyle(

                fontSize:22,

                fontWeight:
                FontWeight.w600,

              ),

            ),

          ],

        ),

      ),

    );

  }
}