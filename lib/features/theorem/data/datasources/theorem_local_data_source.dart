import '../models/theorem_model.dart';

abstract class TheoremLocalDataSource {
  List<TheoremModel> getTheorems();
}

class TheoremLocalDataSourceImpl implements TheoremLocalDataSource {
  final List<TheoremModel> _theorems = [
    TheoremModel(
      id: 't1',
      title: 'Pythagorean Theorem',
      description:
          'In a right triangle, the square of the hypotenuse equals the sum of the squares of the other two sides.',
      imagePath: 'triangle_right',
      date: DateTime(2024, 1, 1),
    ),
    TheoremModel(
      id: 't2',
      title: 'Isosceles Base Angles',
      description:
          'In an isosceles triangle, the angles at the base are equal.',
      imagePath: 'triangle_isosceles',
      date: DateTime(2024, 2, 12),
    ),
    TheoremModel(
      id: 't3',
      title: 'Tangent to a Circle',
      description:
          'A tangent to a circle is perpendicular to the radius drawn to the point of tangency.',
      imagePath: 'circle_tangent',
      date: DateTime(2024, 3, 8),
    ),
    TheoremModel(
      id: 't4',
      title: 'Golden Ratio',
      description:
          'A segment is divided in extreme and mean ratio when the whole is to the larger as the larger is to the smaller.',
      imagePath: 'golden_ratio',
      date: DateTime(2024, 4, 3),
    ),
    TheoremModel(
      id: 't5',
      title: 'Focus and Directrix',
      description:
          'A parabola is the set of points equidistant from a fixed point and a fixed line.',
      imagePath: 'parabola',
      date: DateTime(2024, 5, 20),
    ),
  ];

  @override
  List<TheoremModel> getTheorems() => _theorems;
}
