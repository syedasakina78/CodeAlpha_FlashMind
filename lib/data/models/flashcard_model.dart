class FlashcardModel {
  final String id;
  final String question;
  final String answer;
  final String category;
  final bool isFavorite;
  final DateTime createdAt;

  FlashcardModel({
    required this.id,
    required this.question,
    required this.answer,
    required this.category,
    this.isFavorite = false,
    required this.createdAt,
  });

  FlashcardModel copyWith({
    String? id,
    String? question,
    String? answer,
    String? category,
    bool? isFavorite,
    DateTime? createdAt,
  }) {
    return FlashcardModel(
      id: id ?? this.id,
      question: question ?? this.question,
      answer: answer ?? this.answer,
      category: category ?? this.category,
      isFavorite: isFavorite ?? this.isFavorite,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "question": question,
      "answer": answer,
      "category": category,
      "isFavorite": isFavorite,
      "createdAt": createdAt.toIso8601String(),
    };
  }

  factory FlashcardModel.fromMap(Map<String, dynamic> map) {
    return FlashcardModel(
      id: map["id"],
      question: map["question"],
      answer: map["answer"],
      category: map["category"],
      isFavorite: map["isFavorite"] ?? false,
      createdAt: DateTime.parse(map["createdAt"]),
    );
  }
}