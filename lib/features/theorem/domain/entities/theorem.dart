import 'package:equatable/equatable.dart';

class Theorem extends Equatable {
  final String id;
  final String title;
  final String description;
  final String imagePath;
  final DateTime date;

  const Theorem({
    required this.id,
    required this.title,
    required this.description,
    required this.imagePath,
    required this.date,
  });

  @override
  List<Object?> get props => [id, title, description, imagePath, date];
}
