// example should be 11

import 'dart:io';

void main() async {
  assert(partOne('example.txt') == 11);
  print('RESULT Part one example: ${partOne('example.txt')}');

  final result = partOne('input.txt');
  assert(result == 1873376);
  print('RESULT part one: $result');

  assert(partTwo('example.txt') == 31);
  print('RESULT Part two example: ${partTwo('example.txt')}');

  final result2 = partTwo('input.txt');
  assert(result2 == 18997088);
  print('RESULT part two: $result2');
}

/// get file
int partOne(String fileName) {
  final file = File(fileName);
  final fileContents = file.readAsLinesSync();

  List<int> list1 = [];
  List<int> list2 = [];
  for (final line in fileContents) {
    final split = line.split('   ');
    list1.add(int.parse(split.first));
    list2.add(int.parse(split.last));
  }
  // Sort lists
  list1.sort();
  list2.sort();

  // compare each entry
  int total = 0;
  for (int i = 0; i < list1.length; i++) {
    total += (list1[i] - list2[i]).abs();
  }

  return total;
}

int partTwo(String fileName) {
  int result = 0;

  final file = File(fileName);
  final fileContents = file.readAsLinesSync();

  List<int> list1 = [];
  List<int> list2 = [];
  for (final line in fileContents) {
    final split = line.split('   ');
    list1.add(int.parse(split.first));
    list2.add(int.parse(split.last));
  }

  for (int i = 0; i < list1.length; i++) {
    final num = list1[i];
    final occurences = list2.where((element) => element == num);

    result += num * occurences.length;
  }

  return result;
}
