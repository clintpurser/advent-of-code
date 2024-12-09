import 'dart:io';

void main() async {
  print('RESULT Day 8 example: ${day8('example.txt')} should be 34');
  print('RESULT Day 8: ${day8('input.txt')}');
}

int day8(String fileName) {
  final input = File(fileName).readAsLinesSync();
  int result = 0;

  // get node positions
  Map<String, List<List<int>>> nodes = {};
  for (int y = 0; y < input.length; y++) {
    for (int x = 0; x < input.first.length; x++) {
      if (input[y][x] == '.') continue;

      nodes[input[y][x]] = [
        ...nodes[input[y][x]] ?? [],
        [x, y]
      ];
    }
  }

  // calculate antinode positions
  Set<String> antinodes = {};
  for (final nodeLocations in nodes.values) {
    for (int i = 0; i < nodeLocations.length; i++) {
      // add each node as an antinode as well
      antinodes.add('${nodeLocations[i].first},${nodeLocations[i].last}');
      for (int v = i + 1; v < nodeLocations.length; v++) {
        final a = nodeLocations[i];
        final b = nodeLocations[v];

        final aX = a.first;
        final aY = a.last;

        final bX = b.first;
        final bY = b.last;

        // helper function to check if antinode is in bounds of map
        bool isValid(int x, int y) {
          if (x < 0 || y < 0) return false;
          if (x >= input.first.length || y >= input.length) return false;
          return true;
        }

        // A antinode
        int currentAX = aX;
        int currentAY = aY;
        while (true) {
          int x = currentAX += (aX - bX);
          int y = currentAY += (aY - bY);
          if (isValid(x, y)) {
            antinodes.add('$x,$y');
          } else {
            break;
          }
        }

        // B antinode
        int currentBX = bX;
        int currentBY = bY;
        while (true) {
          int x = currentBX += (bX - aX);
          int y = currentBY += (bY - aY);
          if (isValid(x, y)) {
            antinodes.add('$x,$y');
          } else {
            break;
          }
        }
      }
    }
  }

  return antinodes.length;
}
