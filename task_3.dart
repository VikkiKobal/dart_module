import 'dart:math' as math;

class TCircle {
  double radius;
  TCircle() : radius = 0.0;
  
  TCircle.withRadius(this.radius);

  TCircle.copy(TCircle other) : radius = other.radius;

  void output() {
    print('TCircle(radius: ${radius.toStringAsFixed(2)})');
  }

  double get area => math.pi * radius * radius;

  double get circumference => 2 * math.pi * radius;

  @override
  bool operator ==(Object other) =>
      other is TCircle && (radius - other.radius).abs() < 1e-10;

  @override
  int get hashCode => radius.hashCode;

  TCircle operator +(TCircle other) =>
      TCircle.withRadius(radius + other.radius);

  TCircle operator -(TCircle other) =>
      TCircle.withRadius(math.max(0.0, radius - other.radius));

  TCircle operator *(double factor) =>
      TCircle.withRadius(radius * factor);
}

void main() {
  final circle1 = TCircle.withRadius(5.0);
  print('Коло 1:');
  circle1.output();
  print('Площа: ${circle1.area.toStringAsFixed(2)}');
  print('Довжина: ${circle1.circumference.toStringAsFixed(2)}\n');

  final circle2 = TCircle.copy(circle1);
  print('Коло 2 (копія Кола 1):');
  circle2.output();
  print('Порівняння Коло 1 == Коло 2: ${circle1 == circle2}\n');

  final circle3 = circle1 + circle2;
  print('Коло 3 (Коло 1 + Коло 2):');
  circle3.output();
  print('');

  final circle4 = circle3 - circle1;
  print('Коло 4 (Коло 3 - Коло 1):');
  circle4.output();
  print('');

  final circle5 = circle1 * 2.0;
  print('Коло 5 (Коло 1 * 2):');
  circle5.output();
  print('');

  circle1.radius = 7.0;
  print('Коло 1 після зміни радіуса:');
  circle1.output();
}
