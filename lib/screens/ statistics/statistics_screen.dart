import 'package:flutter/material.dart';

import '../../widgets/stat_card.dart';



class StatisticsScreen extends StatelessWidget {


  const StatisticsScreen({super.key});


  @override
  Widget build(BuildContext context){


    return Scaffold(

      appBar:
      AppBar(

        title:
        const Text("Statistics"),

      ),



      body:
      GridView.count(

        padding:
        const EdgeInsets.all(20),

        crossAxisCount:2,

        crossAxisSpacing:15,

        mainAxisSpacing:15,


        children:[


          const StatCard(

            title:"Cards",

            value:"120",

            icon:Icons.style,

          ),


          const StatCard(

            title:"Streak",

            value:"7",

            icon:Icons.local_fire_department,

          ),


        ],


      ),


    );


  }


}