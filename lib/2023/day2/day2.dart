// ???.### 1,1,3 - 1 arrangement
// .??..??...?##. 1,1,3 - 4 arrangements
// ?#?#?#?#?#?#?#? 1,3,1,6 - 1 arrangement
// ????.#...#... 4,1,1 - 1 arrangement
// ????.######..#####. 1,6,5 - 4 arrangements
// ?###???????? 3,2,1 - 10 arrangements

import 'dart:io';

List<String> testInput1 = [
  '???.### 1,1,3', //- 1 arrangement
  '.??..??...?##. 1,1,3', //- 4 arrangements
  '?#?#?#?#?#?#?#? 1,3,1,6', //- 1 arrangement
  '????.#...#... 4,1,1', //- 1 arrangement
  '????.######..#####. 1,6,5', // - 4 arrangements
  '?###???????? 3,2,1', //- 10 arrangements
  // sum 21
];

List<String> testInput2 = [];

main() async {
  final test = day2_1(testInput1);
  test == 21 ? print('TEST PASSED') : print('TEST FAILED');

  // get input
  File file = File('./lib/day2/input.txt');
  final input = await file.readAsLines();

  // final answer = day1(input);
  // answer == 54081 ? print('PART 1 PASSED') : print('PART 2 FAILED');

  // final test_2 = day1_2(testInput2);
  // test_2 == 281 ? print('TEST 2 PASSED') : print('TEST 2 FAILED');

  // print(day1_2(input));
}

int day2_1(List<String> inputs) {
  int res = 0;
  for (final input in inputs) {
    // split the input using ' '
    final whiteSpaceIndex = input.indexOf(' ');
    final springs = input.substring(0, whiteSpaceIndex);
    print(springs);

    final key = input.substring(whiteSpaceIndex + 1, input.length);
    print(key);
  }

  return res;
}

int day1_2(List<String> input) {
  int res = 0;

  return res;
}
