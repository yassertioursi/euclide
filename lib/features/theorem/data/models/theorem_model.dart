import '../../domain/entities/theorem.dart';

class TheoremModel extends Theorem {
  const TheoremModel({
    required super.id,
    required super.title,
    required super.description,
    required super.imagePath,
    required super.date,
  });

  factory TheoremModel.fromMap(Map<String, dynamic> map) {
    return TheoremModel(
      id: map['id'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
      imagePath: map['imagePath'] as String,
      date: DateTime.parse(map['date'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'imagePath': imagePath,
      'date': date.toIso8601String(),
    };
  }
}
