// Something is wrong with global snow production, and you've been selected to
// take a look. The Elves have even given you a map; on it, they've used stars
// to mark the top fifty locations that are likely to be having problems.

// You've been doing this long enough to know that to restore snow operations,
// you need to check all fifty stars by December 25th.

// Collect stars by solving puzzles. Two puzzles will be made available on
// each day in the Advent calendar; the second puzzle is unlocked when you
// complete the first. Each puzzle grants one star. Good luck!

// You try to ask why they can't just use a weather machine ("not powerful
// enough") and where they're even sending you ("the sky") and why your map
// looks mostly blank ("you sure ask a lot of questions") and hang on did you
// just say the sky ("of course, where do you think snow comes from") when you
// realize that the Elves are already loading you into a trebuchet ("please
// hold still, we need to strap you in").

// As they're making the final adjustments, they discover that their
// calibration document (your puzzle input) has been amended by a very
// young Elf who was apparently just excited to show off her art skills.
// Consequently, the Elves are having trouble reading the values on the
// document.

// The newly-improved calibration document consists of lines of text; each
// line originally contained a specific calibration value that the Elves now
// need to recover. On each line, the calibration value can be found by
// combining the first digit and the last digit (in that order) to form a
// single two-digit number.

// For example:
// 1abc2
// pqr3stu8vwx
// a1b2c3d4e5f
// treb7uchet
// In this example, the calibration values of these four lines are 12, 38, 15,
// and 77. Adding these together produces 142.

// Consider your entire calibration document. What is the sum of all of the calibration values?

import 'dart:ffi';
import 'dart:io';
import 'dart:typed_data';

List<String> testInput1 = [
  '1abc2', // 12
  'pqr3stu8vwx', // 38
  'a1b2c3d4e5f', // 15
  'treb7uchet', // 77
];

List<String> testInput2 = [
  'two1nine', //29
  'eightwothree', // 83
  'abcone2threexyz', // 13
  'xtwone3four', //  24
  '4nineeightseven2', //42
  'zoneight234', // 14
  '7pqrstsixteen', // 76
  // sum 281
];

main() async {
  final test = day1(testInput1);
  test == 142 ? print('TEST PASSED') : print('TEST FAILED');

  // get input
  File file = File('./lib/day1/input.txt');
  final input = await file.readAsLines();

  final answer = day1(input);
  answer == 54081 ? print('PART 1 PASSED') : print('PART 2 FAILED');

  final test_2 = day1_2(testInput2);
  test_2 == 281 ? print('TEST 2 PASSED') : print('TEST 2 FAILED');

  print(day1_2(input));
}

Set<String> numbers = {'1', '2', '3', '4', '5', '6', '7', '8', '9'};

int day1(List<String> input) {
  int res = 0;
  for (String c in input) {
    int calibration = 0;
    for (int i = 0; i < c.length; i++) {
      var char = c[i];
      if (numbers.contains(char)) {
        calibration += int.parse(char) * 10;
        break;
      }
    }

    for (int i = c.length - 1; i >= 0; i--) {
      var char = c[i];
      if (numbers.contains(char)) {
        calibration += int.parse(char);
        break;
      }
    }
    res += calibration;
  }
  return res;
}

Map<String, int> numberWords = {
  'one': 1,
  'two': 2,
  'three': 3,
  'four': 4,
  'five': 5,
  'six': 6,
  'seven': 7,
  'eight': 8,
  'nine': 9,
};

int day1_2(List<String> input) {
  int res = 0;
  for (String c in input) {
    // print('NEW LINE ----------------');
    int calibration = 0;

    // print('FINDING FIRST NUMBER ----');
    for (int i = 0; i < c.length; i++) {
      var char = c[i];

      if (numbers.contains(char)) {
        calibration += int.parse(char) * 10;
        // print('First is ${int.parse(char)}');
        break;
      }

      for (final key in numberWords.keys) {
        if (key[0] == char) {
          // key 'one'
          try {
            final sub = c.substring(i, i + key.length);
            calibration += numberWords[sub]! * 10;
            // print('First is $sub : ${numberWords[sub]!}');
            i = c.length;
            break;
          } catch (e) {
            // do nothing
          }
        }
      }
    }

    // print('FINDING LAST NUMBER -----');
    for (int i = c.length - 1; i >= 0; i--) {
      var char = c[i];
      if (numbers.contains(char)) {
        calibration += int.parse(char);
        break;
      }

      for (final key in numberWords.keys) {
        if (key[0] == char) {
          // key 'one'
          try {
            final sub = c.substring(i, i + key.length);
            calibration += numberWords[sub]!;
            i = -1;
            break;
          } catch (e) {
            // do nothing
          }
        }
      }
    }
    // print('-------');
    // print(c);
    // print('calibration: $calibration');
    res += calibration;
  }
  return res;
}
