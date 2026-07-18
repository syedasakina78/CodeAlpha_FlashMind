import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../data/models/flashcard_model.dart';
import '../data/services/hive_service.dart';


class FlashcardProvider extends ChangeNotifier {

  List<FlashcardModel> _flashcards = [];

  List<FlashcardModel> get flashcards => _flashcards;



  void loadFlashcards(){

    _flashcards =
        HiveService.getFlashcards();

    notifyListeners();

  }



  Future<void> addFlashcard({

    required String question,
    required String answer,
    required String category,

  }) async {


    final card = FlashcardModel(

      id: const Uuid().v4(),

      question: question,

      answer: answer,

      category: category,

      createdAt: DateTime.now(),

    );


    await HiveService.saveFlashcard(card);


    _flashcards.add(card);


    notifyListeners();

  }





  Future<void> deleteFlashcard(
      String id) async {


    await HiveService.deleteFlashcard(id);


    _flashcards.removeWhere(
            (card)=>card.id==id
    );


    notifyListeners();

  }




  Future<void> updateFlashcard(
      FlashcardModel card) async {


    await HiveService.updateFlashcard(card);


    int index =
    _flashcards.indexWhere(
            (item)=>item.id==card.id
    );


    if(index!=-1){

      _flashcards[index]=card;

    }


    notifyListeners();

  }


}