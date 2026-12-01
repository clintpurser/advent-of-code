#!/usr/bin/env bash
# Scaffold lib/<year>/day<N>/ with main.dart, example.txt and input.txt.
# Usage: tool/new_day.sh <day> [year]   (year defaults to the current year)
set -euo pipefail
day="${1:?usage: tool/new_day.sh <day> [year]}"
year="${2:-$(date +%Y)}"
dir="$(cd "$(dirname "$0")/.." && pwd)/lib/$year/day$day"
if [[ -e "$dir/main.dart" ]]; then
  echo "$dir/main.dart already exists" >&2
  exit 1
fi
mkdir -p "$dir"
touch "$dir/example.txt" "$dir/input.txt"
cat > "$dir/main.dart" <<DART
import 'dart:io';

void main() {
  print('RESULT Day $day part 1 example: \${part1('example.txt')} should be ?');
  print('RESULT Day $day part 1: \${part1('input.txt')}');
  // print('RESULT Day $day part 2 example: \${part2('example.txt')} should be ?');
  // print('RESULT Day $day part 2: \${part2('input.txt')}');
}

/// Reads a file that sits next to this script, wherever you run it from.
List<String> readLines(String fileName) =>
    File.fromUri(Platform.script.resolve(fileName)).readAsLinesSync();

int part1(String fileName) {
  final input = readLines(fileName);
  return 0;
}

int part2(String fileName) {
  final input = readLines(fileName);
  return 0;
}
DART
echo "Created $dir"
"$(dirname "$0")/fetch_input.sh" "$day" "$year" || echo "Run tool/fetch_input.sh $day $year once the puzzle unlocks."
