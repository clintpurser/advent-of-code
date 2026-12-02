import 'dart:io';

void main() {
  const examples = {
    'obbvb': 15,
    'roygbv': 11,
    'vbgyor': 30,
    'vvvvvv': 35,
  };
  for (final MapEntry(key: program, value: expected) in examples.entries) {
    print(
        'RESULT Day 2 part 1 example $program: ${part1(program)} should be $expected');
  }

  final input = readInput('input.txt');
  // print('RESULT Day 2 part 1: ${part1(input)}');

  const examples2 = {
    'rybryb': 32,
    'vrvbvg': 33,
    'groovyyoyo': 55,
    'roygbvroygbvroygbv': 103,
  };

  for (final MapEntry(key: program, value: expected) in examples2.entries) {
    print(
        'RESULT Day 2 part 2 example $program: ${part2(program)} should be $expected');
  }

  print('RESULT Day 2 part 2: ${part2(input)}');
}

/// Reads a file that sits next to this script, wherever you run it from,
/// with the trailing newline trimmed off.
String readInput(String fileName) =>
    File.fromUri(Platform.script.resolve(fileName)).readAsStringSync().trim();

int part1(String program) {
  String roygbv = 'roygbv';

  int res = 0;
  String lastChar = 'r';
  for (int i = 0; i < program.length; i++) {
    String char = program[i];

    if (roygbv.indexOf(lastChar) < roygbv.indexOf(char)) {
      res += roygbv.indexOf(char) - roygbv.indexOf(lastChar);
    } else {
      res += roygbv.indexOf(char) - roygbv.indexOf(lastChar) + 6;
    }
    lastChar = char;
  }

  return res;
}

int part2(String program) {
  String rvbgyo = 'rvbgyo';

  String sorted = '';
  for (int i = 0; i < rvbgyo.length; i++) {
    int j = rvbgyo[i].allMatches(program).length;

    for (j; j > 0; j--) {
      sorted += rvbgyo[i];
    }
  }

  return part1(sorted);
}
