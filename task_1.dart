import 'dart:io';

void main() {
  List<double> X = [];

  stdout.write('Введіть кількість елементів масиву: ');
  String? input = stdin.readLineSync();
  int? n = int.tryParse(input ?? '');

  if (n == null || n <= 0) {
    print('К-сть має бути  додатнім числом.');
    return;
  }

  print('Введіть $n дійсних чисел:');
  for (int i = 0; i < n; i++) {
    stdout.write('Елемент ${i + 1}: ');
    String? numberInput = stdin.readLineSync();
    double? number = double.tryParse(numberInput ?? '');

    if (number == null) {
      print('Спробуйте ще раз.');
      i--; 
      continue;
    }

    X.add(number);
  }

  print('Початковий масив: $X');
  X.sort();
  print('Відсортований масив: $X');
}