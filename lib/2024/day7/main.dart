import 'dart:io';

void main() async {
  print('RESULT Day 7 example: ${day7('example.txt')} should be 11387');
  print('RESULT Day 7: ${day7('input.txt')}');
}

int day7(String fileName) {
  final input = File(fileName).readAsLinesSync();
  int result = 0;

  for (final line in input) {
    final numbers =
        line.split(RegExp(r"(: | )")).map((e) => int.parse(e)).toList();

    int target = numbers.first;

    numbers.removeAt(0);
    if (isValid(target, numbers, 0)) result += target;
  }

  return result;
}

bool isValid(int target, List<int> numbers, int current) {
  if (current > target) return false;
  if (numbers.isEmpty && target == current) return true;
  if (numbers.isEmpty) return false;

  List<int> newNumbers = [...numbers];
  final int first = newNumbers.first;
  newNumbers.removeAt(0);

  return (isValid(target, newNumbers, current + first) ||
      isValid(target, newNumbers, current * first) ||
      isValid(target, newNumbers, int.parse('$current$first')));
}
