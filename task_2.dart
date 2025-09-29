import 'dart:io';

Map<String, double>? solve2x2({
  required double a1,
  required double b1,
  required double c1,
  required double a2,
  required double b2,
  required double c2,
}) {
  final D = a1 * b2 - a2 * b1;

  if (D.abs() < 1e-10) {
    if ((c1 * b2 - c2 * b1).abs() < 1e-10 && (a1 * c2 - a2 * c1).abs() < 1e-10) {
      print('Система має нескінченно багато розв’язків.');
    } else {
      print('Система не має розв’язків.');
    }
    return null;
  }

  return {
    'x': (c1 * b2 - c2 * b1) / D,
    'y': (a1 * c2 - a2 * c1) / D,
  };
}

void main() {
  double? readDouble(String prompt) {
    stdout.write(prompt);
    return double.tryParse(stdin.readLineSync() ?? '');
  }

  final a1 = readDouble('a1: ');
  final b1 = readDouble('b1: ');
  final c1 = readDouble('c1: ');
  final a2 = readDouble('a2: ');
  final b2 = readDouble('b2: ');
  final c2 = readDouble('c2: ');

  if ([a1, b1, c1, a2, b2, c2].contains(null)) {
    print('Усі коефіцієнти мають бути дійсними числами.');
    return;
  }

  final result = solve2x2(a1: a1!, b1: b1!, c1: c1!, a2: a2!, b2: b2!, c2: c2!);

  if (result != null) {
    print('Розв’язок: x = ${result['x']!.toStringAsFixed(4)}, y = ${result['y']!.toStringAsFixed(4)}');
  }
}