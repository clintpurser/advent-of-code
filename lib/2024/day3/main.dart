import 'dart:io';

void main() async {
  print('RESULT Day 3 example: ${day3('example.txt')}');
  print('RESULT Day 3: ${day3('input.txt')}');
}

int day3(String fileName) {
  final input = File(fileName).readAsStringSync();

  RegExp regex = RegExp(r"(don't\(\)|do\(\))|mul\((\d{1,3}),(\d{1,3})\)");
  final matches = regex.allMatches(input).toList();

  bool isDo = true;
  int result = 0;

  for (final match in matches) {
    if (match.group(0)!.contains('do()')) {
      isDo = true;
    } else if (match.group(0)!.contains('don\'t()')) {
      isDo = false;
    } else if (isDo) {
      final num1 = int.parse(match.group(2)!);
      final num2 = int.parse(match.group(3)!);
      result += num1 * num2;
    }
  }

  return result;
}
