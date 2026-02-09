import 'dart:io';
import 'dart:math';

void main() {
  stdout.write('Введите первое значение: ');
  String num1 = stdin.readLineSync()!.trim();

  stdout.write('Введите операцию (+, -, *, /, ~/ , %, pow, ==, !=, >, <, >=, <=, &&, ||, !): ');
  String op = stdin.readLineSync()!.trim();

  if (op == '!') {
    bool value = _parseBool(num1);
    stdout.writeln('Результат: ${!value}');
    return;
  }

  stdout.write('Введите второе значение: ');
  String num2 = stdin.readLineSync()!.trim();

  if (op == '&&' || op == '||') {
    bool a = _parseBool(num1);
    bool b = _parseBool(num2);

    switch (op) {
      case '&&':
        stdout.writeln('Результат: ${a && b}');
        break;
      case '||':
        stdout.writeln('Результат: ${a || b}');
        break;
    }
    return;
  }

  double a = double.parse(num1);
  double b = double.parse(num2);

  switch (op) {
    case '+':
      stdout.writeln('Результат: ${a + b}');
      break;
    case '-':
      stdout.writeln('Результат: ${a - b}');
      break;
    case '*':
      stdout.writeln('Результат: ${a * b}');
      break;
    case '/':
      if (b == 0) {
        stdout.writeln('Ошибка: деление на ноль!');
      } else {
        stdout.writeln('Результат: ${a / b}');
      }
      break;
    case '~/':
      if (b == 0) {
        stdout.writeln('Ошибка: деление на ноль!');
      } else {
        stdout.writeln('Результат: ${a ~/ b}');
      }
      break;
    case '%':
      if (b == 0) {
        stdout.writeln('Ошибка: деление на ноль!');
      } else {
        stdout.writeln('Результат: ${a % b}');
      }
      break;
    case 'pow':
      stdout.writeln('Результат: ${pow(a, b)}');
      break;
    case '==':
      stdout.writeln('Результат: ${a == b}');
      break;
    case '!=':
      stdout.writeln('Результат: ${a != b}');
      break;
    case '>':
      stdout.writeln('Результат: ${a > b}');
      break;
    case '<':
      stdout.writeln('Результат: ${a < b}');
      break;
    case '>=':
      stdout.writeln('Результат: ${a >= b}');
      break;
    case '<=':
      stdout.writeln('Результат: ${a <= b}');
      break;
    default:
      stdout.writeln('Неизвестная операция: $op');
  }
}

bool _parseBool(String s) {
  s = s.toLowerCase().trim();
  return s == 'true' || s == '1' || s == 'да' || s == 'д';
}