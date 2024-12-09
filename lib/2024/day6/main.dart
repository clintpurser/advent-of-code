import 'dart:io';

void main() async {
  print('RESULT Day 6 example: ${day6('example.txt')} should be 41');
  print('RESULT Day 6: ${day6('input.txt')}');
}

int day6(String fileName) {
  final input = File(fileName).readAsLinesSync();

  int startX = 0;
  int startY = 0;

  for (int y = 0; y < input.length; y++) {
    for (int x = 0; x < input.first.length; x++) {
      if (input[y][x] == '^') {
        startX = x;
        startY = y;
        break;
      }
    }
  }

  int result = 0;
  for (int y = 0; y < input.length; y++) {
    for (int x = 0; x < input.first.length; x++) {
      if (input[y][x] == '^' || input[y][x] == '#') continue;

      List<String> newInput = [];
      for (final row in input) {
        newInput.add(row);
      }

      newInput[y] = newInput[y].replaceRange(x, x + 1, '#');
      final stopsGuard = search(startX, startY, 0, newInput);
      if (stopsGuard) result += 1;

      newInput[y] = newInput[y].replaceRange(x, x + 1, '.');
    }
  }

  return result;
}

List<List<int>> directions = [
  [0, -1], // up
  [1, 0], // right
  [0, 1], // down
  [-1, 0], // left
];

bool search(int x, int y, int direction, List<String> mappedArea) {
  if (x < 0 || x >= mappedArea.first.length) return false;
  if (y < 0 || y >= mappedArea.length) return false;
  if (mappedArea[y][x] == '#') throw Exception('Obstacle ahead, turn right!');

  try {
    if (mappedArea[y][x] == '$direction') {
      return true;
    }
    if (mappedArea[y][x] == '.' || mappedArea[y][x] == '^') {
      mappedArea[y] = mappedArea[y].replaceRange(x, x + 1, '$direction');
    }

    return search(
      x + directions[direction].first,
      y + directions[direction].last,
      direction,
      mappedArea,
    );
  } on StackOverflowError {
    return true;
  } catch (e) {
    // Turn Right
    direction += 1;
    if (direction >= 4) direction = 0;
    return search(x, y, direction, mappedArea);
  }
}
