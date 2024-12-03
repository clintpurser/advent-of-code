import 'dart:io';

void main() async {
  final partOneExample = partOne('example.txt');
  assert(partOneExample == 2);
  print('RESULT Part one example: $partOneExample');

  final partOneResult = partOne('input.txt');
  // assert(partOneResult == 472);
  print('RESULT part one: $partOneResult');

  final partTwoExample = partTwo('example.txt');
  assert(partTwoExample == 4);
  print('RESULT Part two example: $partTwoExample');

  final partTwoResult = partTwo('input.txt');
  // assert(partTwoResult == 18997088);
  print('RESULT part two: $partTwoResult');
}

/// get file
int partOne(String fileName) {
  final file = File(fileName);
  final fileContents = file.readAsLinesSync();

  int result = 0;
  for (final line in fileContents) {
    final report = line.split(' ').map((e) => int.parse(e)).toList();
    if (isSafe(report)) result++;
  }

  return result;
}

bool isSafe(List<int> report) {
  // The levels are either all increasing or all decreasing.
  if (!increasing(report) && !decreasing(report)) {
    return false;
  }

  // Any two adjacent levels differ by at least one and at most three.
  return safeIncrement(report);
}

bool increasing(List<int> report) {
  int? last;
  for (final level in report) {
    if (last == null) {
      last = level;
      continue;
    }

    if (level <= last) return false;
    last = level;
  }
  return true;
}

bool decreasing(List<int> report) {
  int? last;
  for (final level in report) {
    if (last == null) {
      last = level;
      continue;
    }

    if (level >= last) return false;
    last = level;
  }
  return true;
}

bool safeIncrement(List<int> report) {
  int? last;
  for (final level in report) {
    if (last == null) {
      last = level;
      continue;
    }

    if ((last - level).abs() > 3) return false;
    last = level;
  }
  return true;
}

int partTwo(String fileName) {
  final file = File(fileName);
  final fileContents = file.readAsLinesSync();

  int result = 0;
  for (final line in fileContents) {
    final report = line.split(' ').map((e) => int.parse(e)).toList();
    if (isSafeWithProblemDampener(report)) result++;
  }

  return result;
}

// total brute force - not good
bool isSafeWithProblemDampener(List<int> report) {
  if (isSafe(report)) return true;

  for (int i = 0; i < report.length; i++) {
    final newReport = [...report];
    newReport.removeAt(i);
    if (isSafe(newReport)) return true;
  }

  return false;
}



// 7 6 4 2 1: Safe because the levels are all decreasing by 1 or 2.
// 1 2 7 8 9: Unsafe because 2 7 is an increase of 5.
// 9 7 6 2 1: Unsafe because 6 2 is a decrease of 4.
// 1 3 2 4 5: Unsafe because 1 3 is increasing but 3 2 is decreasing.
// 8 6 4 4 1: Unsafe because 4 4 is neither an increase or a decrease.
// 1 3 6 7 9: Safe because the levels are all increasing by 1, 2, or 3.