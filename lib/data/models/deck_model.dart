class DeckModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final int totalCards;
  final int completedCards;

  DeckModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.totalCards,
    this.completedCards = 0,
  });


  double get progress {

    if(totalCards == 0){
      return 0;
    }

    return completedCards / totalCards;
  }


  DeckModel copyWith({
    String? title,
    String? description,
    String? category,
    int? totalCards,
    int? completedCards,
  }){

    return DeckModel(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      totalCards: totalCards ?? this.totalCards,
      completedCards:
      completedCards ?? this.completedCards,
    );
  }
}