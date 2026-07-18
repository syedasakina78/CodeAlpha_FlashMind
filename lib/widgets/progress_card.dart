import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';


class ProgressCard extends StatelessWidget {


  final double progress;


  const ProgressCard({

    super.key,

    required this.progress,

  });



  @override
  Widget build(BuildContext context) {


    return Container(

      padding:
      const EdgeInsets.all(20),


      decoration: BoxDecoration(

        color:AppColors.surface,

        borderRadius:
        BorderRadius.circular(20),

      ),



      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,


        children: [


          const Text(

            "Daily Progress",

            style: TextStyle(

              fontSize:18,

              fontWeight:FontWeight.bold,

            ),

          ),


          const SizedBox(height:15),



          LinearProgressIndicator(

            value:progress,

            minHeight:10,

            borderRadius:
            BorderRadius.circular(10),

          ),

        ],

      ),

    );

  }
}