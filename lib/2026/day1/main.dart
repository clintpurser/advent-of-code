import 'dart:io';

void main() {
  print('RESULT Day 1 part 1 example: ${part1('example.txt')} should be 186276?');
  print('RESULT Day 1 part 1: ${part1('input.txt')}');
  print('RESULT Day 1 part 2 example: ${part2('example.txt')} should be 193050?');
  print('RESULT Day 1 part 2: ${part2('input.txt')}');
}

int part1(String fileName) {
  
  final dir = File.fromUri(Platform.script).parent.path;
  final file = File('$dir/$fileName');
  final lines =  file.readAsLinesSync();
  final numbers = lines.map(int.parse).toList();

  Map<int, int> inventory  = {};


   for (int num in numbers) {
      inventory[num] = (inventory[num] ?? 0) + 1;
   }
   
   // Sort the inventory by value in descending order
   final sorted = inventory.entries.toList()..sort(((a, b) => b.value.compareTo(a.value)));
   // multiply top 3 together and return result
   int result = sorted[0].key * sorted[1].key *sorted[2].key;
   return result;
}

int part2(String fileName) {
   final dir = File.fromUri(Platform.script).parent.path;
  final file = File('$dir/$fileName');
  final lines =  file.readAsLinesSync();
  final numbers = lines.map(int.parse).toList();

  Map<int, int> inventory  = {};


   for (int num in numbers) {
      inventory[num] = (inventory[num] ?? 0) + 1;
   }
   
   // Sort the inventory by value in descending order
   final sorted = inventory.entries.toList()..sort(((a, b) => a.value.compareTo(b.value)));

   // multiply top 3 together and return result
   int result = sorted[0].key * sorted[1].key *sorted[2].key;
   return result;
}
