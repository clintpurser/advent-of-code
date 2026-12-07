import 'dart:io';
import 'dart:convert';

void main() {
  const examples = {
    '''#...#
.....
.....
.....
#...#''': 1,
    '''.#..#
.....
.....
.#..#''': 1,
    '''.....
.....
.....
.##..
.##..
.....''': 1,
    '''#.###
.##.#
##.##
.#.#.
.##.#''': 1,
    '''#..#
.##.
.##.
#..#''': 2,
    '''#...#
.....
..#.#
.....
#.#.#''': 2,
    '''#...#..
.......
..#...#
.......
#...#..
.......
..#...#''': 2,
    '''.##..
.##.#
.....
#.##.
..##.''': 2,
    '''#.#.#
.....
#.#.#
.....
#.#.#''': 5,
    '''#####
#####
#####
#####
#####''': 30
  };
  // for (final MapEntry(key: program, value: expected) in examples.entries) {
  //   print('RESULT day 4 part 1 example: ${part1(program)} should be $expected');
  // }

  final input = readInput('input.txt');

  const examples2 = {
    '''#...#
.....
.....
.....
#...#''': 1,
    '''.#...
....#
.....
#....
...#.''': 1,
    '''..#..
.....
#...#
.....
..#..''': 1,
    '''....#..
.......
#......
.......
......#
.......
..#....''': 1,
    '''#..#..#
.......
.......
#..#..#
.......
.......
#..#..#''': 6,
    '''..#....
....#..
.#....#
...#...
#....#.
..#....
....#..''': 6,
    '''#.###
.##.#
##.##
.#.#.
.##.#''': 5,
    '''#######
#######
#######
#######
#######
#######
#######''': 196,
  };

  for (final MapEntry(key: program, value: expected) in examples2.entries) {
    print('RESULT day 4 part 2 example: ${part2(program)} should be $expected');
  }

  print('RESULT day 4 part 2: ${part2(input)}');
}

/// Reads a file that sits next to this script, wherever you run it from,
/// with the trailing newline trimmed off.
String readInput(String fileName) =>
    File.fromUri(Platform.script.resolve(fileName)).readAsStringSync().trim();

List<List<String>> process(String mapData) =>
    LineSplitter.split(mapData.trim()).map((line) => line.split('')).toList();

/// finds the number of cubes from a verified origin point
int findCubes(int xStart, int y, List<List<String>> map) {
  int cubes = 0;
  int length = 0;
  for (int x = xStart + 1; x < map[0].length; x++) {
    length++;
    if (map[y][x] == '#') {
      if (verifyCube(x, y, length, map)) cubes++;
    }
  }
  return cubes;
}

/// verifies a cube starting from the second '#' relative to the first in a cube
bool verifyCube(int xStart, int yStart, int length, List<List<String>> map) {
  int higherY = yStart + length;
  int lowerX = xStart - length;
  if (higherY >= map.length) return false;
  if (map[higherY][xStart] != '#') return false;
  if (map[higherY][lowerX] != '#') return false;

  return true;
}

int part1(String program) {
  List<List<String>> map = process(program);

  int res = 0;
  for (int y = 0; y < map.length; y++) {
    for (int x = 0; x < map[0].length; x++) {
      if (map[y][x] == '#') res += findCubes(x, y, map);
    }
  }

  return res;
}

int part2(String program) {
  List<List<String>> map = process(program);

  int res = 0;
  for (int y = 0; y < map.length; y++) {
    for (int x = 0; x < map[0].length; x++) {
      if (map[y][x] == '#') {
        for (int y2 = y; y2 < map.length; y2++) {
          for (int x2 = x + 1; x2 < map[0].length; x2++) {
            if (map[y2][x2] == '#') {
              int dy = y2 - y;
              int dx = x2 - x;
              int rx = -dy;
              int ry = dx;

              int y3 = y2 + ry;
              int x3 = x2 + rx;
              bool tree3 = y3 >= 0 &&
                  x3 >= 0 &&
                  map.elementAtOrNull(y3)?.elementAtOrNull(x3) == '#';

              int y4 = y + ry;
              int x4 = x + rx;
              bool tree4 = y4 >= 0 &&
                  x4 >= 0 &&
                  map.elementAtOrNull(y4)?.elementAtOrNull(x4) == '#';

              if (tree3 && tree4) res++;
            }
          }
        }
      }
    }
  }

  return res;
}
