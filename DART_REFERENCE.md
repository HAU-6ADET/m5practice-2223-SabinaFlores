# Dart syntax reference

Use these examples to look up Dart syntax. Read your activity brief for the rules you need to implement.

## Read and parse input

~~~dart
import 'dart:io';

final text = stdin.readLineSync()?.trim() ?? '';
final wholeNumber = int.tryParse(text);
final decimalNumber = double.tryParse(text);
final isFiniteNumber = decimalNumber?.isFinite ?? false;
~~~

Put the input statements inside main or another function. The parse methods return null when the text is invalid. A parsed double can still be NaN or infinite.

## Choose a branch

~~~dart
switch (direction) {
  case 'N':
    print('North');
    break;
  case 'S':
    print('South');
    break;
  default:
    print('Unknown direction');
}
~~~

An if, else if, and else chain checks conditions from top to bottom and runs the first matching branch.

## Retry or repeat

~~~dart
int? laps;
while (laps == null) {
  stdout.write('Enter a whole number of laps: ');
  laps = int.tryParse(stdin.readLineSync()?.trim() ?? '');
}
~~~

A while loop can run zero times. A do-while loop runs its body once before it checks the condition.

~~~dart
var lap = 0;
do {
  lap += 1;
  print('Lap $lap');
} while (lap < 3);
~~~

## Round and display

~~~dart
final lengthInCentimeters = (1.276 * 100).round();
final display = 1.276.toStringAsFixed(2);
~~~

The first expression gives an integer, 128. The second gives a string, 1.28. Use the activity's rules to decide when to round a calculation. Format the result when you print it.
