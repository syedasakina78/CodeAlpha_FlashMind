class UserProgressModel {

  final int cardsStudied;
  final int completedDecks;
  final int streakDays;
  final double accuracy;
  final int dailyGoal;


  UserProgressModel({

    this.cardsStudied = 0,
    this.completedDecks = 0,
    this.streakDays = 0,
    this.accuracy = 0,
    this.dailyGoal = 20,

  });


  double get goalProgress {

    if(dailyGoal == 0){
      return 0;
    }

    return cardsStudied / dailyGoal;

  }


}