import 'package:flutter/material.dart';

import '../core/constants/app_sizes.dart';


class PrimaryButton extends StatelessWidget {


  final String text;
  final VoidCallback onPressed;
  final IconData? icon;


  const PrimaryButton({

    super.key,

    required this.text,

    required this.onPressed,

    this.icon,

  });



  @override
  Widget build(BuildContext context) {


    return SizedBox(

      width: double.infinity,

      height: AppSizes.buttonHeight,


      child: ElevatedButton(

        onPressed:onPressed,


        child: icon == null

            ?

        Text(text)

            :

        Row(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Icon(icon),

            const SizedBox(width:10),

            Text(text),

          ],

        ),

      ),

    );

  }
}