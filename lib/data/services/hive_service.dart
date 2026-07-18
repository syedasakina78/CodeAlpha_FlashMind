import 'package:hive_flutter/hive_flutter.dart';

import '../models/flashcard_model.dart';
import '../models/user_progress_model.dart';

import 'storage_keys.dart';


class HiveService {


  // ==============================
  // FLASHCARD OPERATIONS
  // ==============================


  static Future<void> saveFlashcard(
      FlashcardModel flashcard) async {

    final box = Hive.box(
      StorageKeys.flashcardsBox,
    );

    await box.put(
      flashcard.id,
      flashcard.toMap(),
    );
  }



  static List<FlashcardModel> getFlashcards(){

    final box = Hive.box(
      StorageKeys.flashcardsBox,
    );


    return box.values.map((item){

      return FlashcardModel.fromMap(
        Map<String,dynamic>.from(item),
      );

    }).toList();

  }



  static Future<void> deleteFlashcard(
      String id) async {

    final box = Hive.box(
      StorageKeys.flashcardsBox,
    );


    await box.delete(id);

  }



  static Future<void> updateFlashcard(
      FlashcardModel flashcard) async {


    final box = Hive.box(
      StorageKeys.flashcardsBox,
    );


    await box.put(
      flashcard.id,
      flashcard.toMap(),
    );

  }




  // ==============================
  // USER PROGRESS
  // ==============================



  static Future<void> saveProgress(
      Map<String,dynamic> progress) async {


    final box = Hive.box(
      StorageKeys.progressBox,
    );


    await box.put(
      "user_progress",
      progress,
    );

  }



  static Map<String,dynamic>? getProgress(){

    final box = Hive.box(
      StorageKeys.progressBox,
    );


    final data =
    box.get("user_progress");


    if(data == null){
      return null;
    }


    return Map<String,dynamic>.from(data);

  }



  // ==============================
  // CLEAR DATABASE
  // ==============================


  static Future<void> clearAll() async {

    await Hive.box(
      StorageKeys.flashcardsBox,
    ).clear();


    await Hive.box(
      StorageKeys.progressBox,
    ).clear();

  }


}