import 'package:flutter/material.dart';


class EmptyState extends StatelessWidget {


  final String message;


  const EmptyState({

    super.key,

    required this.message,

  });



  @override
  Widget build(BuildContext context) {


    return Center(

      child: Column(

        mainAxisAlignment:
        MainAxisAlignment.center,


        children: [


          const Icon(

            Icons.menu_book_outlined,

            size:80,

          ),


          const SizedBox(height:20),


          Text(

            message,

            style:const TextStyle(

              fontSize:18,

            ),

          ),

        ],

      ),

    );

  }
}