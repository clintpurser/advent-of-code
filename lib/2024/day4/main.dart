import 'dart:io';

void main() async {
  print('RESULT Day 4 example: ${day4('example.txt')}');
  print('RESULT Day 4: ${day4('input.txt')}');
}

int day4(String fileName) {
  final input = File(fileName).readAsLinesSync();
  int result = 0;

  for (int y = 0; y < input.length; y++) {
    for (int x = 0; x < input.first.length; x++) {
      if (input[y][x] == 'A') {
        // search in all 8 directions
        // up
        if (isXMas(x, y, input)) result++;
      }
    }
  }

  return result;
}

///
///   M..
///   .A.
///   ..S
///
///   ..M
///   .A.
///   S..
///
///   S..
///   .A.
///   ..M
///
///   ..S
///   .A.
///   M..
///
///
///
///
///
bool isXMas(int x, int y, List<String> words) {
  int count = 0;

  // top left
  if (search(x - 1, y + 1, 1, -1, words, 0)) count++;
  // top right
  if (search(x + 1, y + 1, -1, -1, words, 0)) count++;
  // bottom left
  if (search(x - 1, y - 1, 1, 1, words, 0)) count++;
  // bottom right
  if (search(x + 1, y - 1, -1, 1, words, 0)) count++;

  if (count == 2) return true;
  return false;
}

const mas = 'MAS';

bool search(int x, int y, int oX, int oY, List<String> words, int current) {
  if (x < 0 || x >= words.first.length) return false;
  if (y < 0 || y >= words.length) return false;
  if (words[y][x] != mas[current]) return false;

  try {
    if (words[y][x] == mas[current]) {
      if (current == 2) return true;

      // add offset and call search again;
      return search(x + oX, y + oY, oX, oY, words, current + 1) ? true : false;
    }
  } catch (e) {
    print(e);
  }

  return false;
}
