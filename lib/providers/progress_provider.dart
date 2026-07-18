import 'package:flutter/material.dart';


class ProgressProvider extends ChangeNotifier {


  int cardsStudied = 0;

  int completedDecks = 0;

  int streakDays = 0;

  double accuracy = 0;


  int dailyGoal = 20;



  double get progress {


    if(dailyGoal == 0){

      return 0;

    }


    return cardsStudied / dailyGoal;

  }




  void increaseCardsStudied(){


    cardsStudied++;


    notifyListeners();

  }



  void updateAccuracy(double value){


    accuracy = value;


    notifyListeners();

  }




  void resetProgress(){


    cardsStudied = 0;

    completedDecks = 0;

    streakDays = 0;

    accuracy = 0;


    notifyListeners();

  }



}