import 'package:flutter/material.dart';


class CustomTextField extends StatelessWidget {


  final String hint;
  final TextEditingController controller;
  final int maxLines;


  const CustomTextField({

    super.key,

    required this.hint,

    required this.controller,

    this.maxLines = 1,

  });



  @override
  Widget build(BuildContext context) {


    return TextField(

      controller: controller,

      maxLines:maxLines,


      decoration: InputDecoration(

        hintText:hint,

      ),

    );

  }
}