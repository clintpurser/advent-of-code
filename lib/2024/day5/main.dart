import 'dart:io';

void main() async {
  print('RESULT Day 5 example: ${day5('example.txt')}');
  print('RESULT Day 5: ${day5('input.txt')}');
}

int day5(String fileName) {
  final input = File(fileName).readAsLinesSync();
  final List<List<int>> rules = [];
  final List<List<int>> fixedLines = [];

  // parse input
  for (final line in input) {
    // rules
    if (line.contains('|')) {
      final rule = line.split('|').map((e) => int.parse(e)).toList();
      rules.add(rule);
      // pages
    } else if (line.contains(',')) {
      final pages = line.split(',').map((e) => int.parse(e)).toList();
      bool isFixed = false;
      for (final rule in rules) {
        if (pages.contains(rule.first) && pages.contains(rule.last)) {
          if (pages.indexOf(rule.first) > pages.indexOf(rule.last)) {
            pages.remove(rule.first);
            pages.insert(pages.indexOf(rule.last), rule.first);

            isFixed = true;
          }
        }
      }
      for (final rule in rules) {
        if (pages.contains(rule.first) && pages.contains(rule.last)) {
          if (pages.indexOf(rule.first) > pages.indexOf(rule.last)) {
            pages.remove(rule.first);
            pages.insert(pages.indexOf(rule.last), rule.first);

            isFixed = true;
          }
        }
      }

      if (isFixed) fixedLines.add(pages);
    }
  }

  // result is the sum of middle value of each approved line
  int result = 0;
  for (final line in fixedLines) {
    final middle = (line.length / 2).floor();
    result += line[middle];
    // print(line);
    // print(line[middle]);
  }

  return result;
}
