import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/models/flashcard_model.dart';
import '../../providers/flashcard_provider.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/primary_button.dart';


class AddFlashcardScreen extends StatefulWidget {

  final FlashcardModel? flashcard;


  const AddFlashcardScreen({
    super.key,
    this.flashcard,
  });


  @override
  State<AddFlashcardScreen> createState() =>
      _AddFlashcardScreenState();

}



class _AddFlashcardScreenState
    extends State<AddFlashcardScreen> {


  late TextEditingController questionController;
  late TextEditingController answerController;
  late TextEditingController categoryController;



  bool get isEditing =>
      widget.flashcard != null;



  @override
  void initState(){

    super.initState();


    questionController =
        TextEditingController(
          text: widget.flashcard?.question ?? "",
        );


    answerController =
        TextEditingController(
          text: widget.flashcard?.answer ?? "",
        );


    categoryController =
        TextEditingController(
          text: widget.flashcard?.category ?? "",
        );

  }



  @override
  void dispose(){

    questionController.dispose();
    answerController.dispose();
    categoryController.dispose();

    super.dispose();

  }




  Future<void> saveCard() async{


    if(questionController.text.trim().isEmpty ||
        answerController.text.trim().isEmpty){

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content:
          Text("Enter question and answer"),
        ),

      );

      return;

    }



    final provider =
    Provider.of<FlashcardProvider>(
      context,
      listen:false,
    );



    if(isEditing){


      final updatedCard =
      widget.flashcard!.copyWith(

        question:
        questionController.text.trim(),

        answer:
        answerController.text.trim(),

        category:
        categoryController.text.trim(),

      );


      await provider.updateFlashcard(
          updatedCard
      );


    }

    else{


      await provider.addFlashcard(

        question:
        questionController.text.trim(),

        answer:
        answerController.text.trim(),

        category:
        categoryController.text.trim().isEmpty
            ?
        "General"
            :
        categoryController.text.trim(),

      );


    }



    Navigator.pop(context,true);


  }





  @override
  Widget build(BuildContext context){


    return Scaffold(

      appBar: AppBar(

        title:

        Text(

          isEditing
              ?
          "Edit Flashcard"
              :
          "Add Flashcard",

        ),

      ),



      body:

      SingleChildScrollView(

        padding:
        const EdgeInsets.all(20),


        child:

        Column(

          children:[



            CustomTextField(

              hint:"Question",

              controller:
              questionController,

            ),



            const SizedBox(height:20),




            CustomTextField(

              hint:"Answer",

              controller:
              answerController,

              maxLines:4,

            ),




            const SizedBox(height:20),




            CustomTextField(

              hint:"Category",

              controller:
              categoryController,

            ),




            const SizedBox(height:30),




            PrimaryButton(

              text:

              isEditing
                  ?
              "Update Card"
                  :
              "Save Card",


              onPressed:
              saveCard,

            ),



          ],

        ),

      ),

    );

  }

}