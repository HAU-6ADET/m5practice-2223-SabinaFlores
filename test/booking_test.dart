import 'dart:convert';
import 'dart:io';

import 'package:test/test.dart';

Future<String> runBooking(List<String> answers) async {
  final app = await Process.start(Platform.resolvedExecutable, [
    'run',
    'lib/main.dart',
  ]);
  final output = app.stdout.transform(utf8.decoder).join();
  final errors = app.stderr.transform(utf8.decoder).join();
  app.stdin.writeln(answers.join('\n'));
  await app.stdin.close();
  expect(await app.exitCode, 0, reason: await errors);
  return output;
}

void main() {
  test('Menu shows both rates and accepts a bike code', () async {
    final output = await runBooking(['Guest', 'N', '2', '1', '0', '200', 'N']);
    expect(output, matches(RegExp(r'1\s+Standard\s+PHP\s*70\.00')));
    expect(output, matches(RegExp(r'2\s+Cargo\s+PHP\s*120\.00')));
    expect(output, contains('Hours: '));
  });

  test('Cargo uses the rate from the menu', () async {
    final output = await runBooking(['Guest', 'N', '2', '1', '0', '200', 'N']);
    expect(output, contains('Gross: PHP 120.00'));
  });

  test('Cash retries nonfinite and insufficient payments', () async {
    final output = await runBooking([
      'Guest',
      'N',
      '1',
      '1',
      '0',
      'NaN',
      'Infinity',
      '1',
      '80',
      'N',
    ]);
    expect('Enter a valid payment'.allMatches(output), hasLength(3));
    expect(output, contains('Change: PHP 4.75'));
  });

  test('Only paid bookings are counted and numbered', () async {
    final output = await runBooking([
      'Guest',
      'N',
      '0',
      'Y',
      'First',
      'N',
      '1',
      '1',
      '0',
      '80',
      'Y',
      'Second',
      'N',
      '1',
      '1',
      '0',
      '80',
      'N',
    ]);
    expect(output, contains('Booking 1 | First'));
    expect(output, contains('Booking 2 | Second'));
    expect(output, contains('Paid bookings: 2'));
  });
  test('Duration retries above eight hours and still accepts eight', () async {
    final output = await runBooking([
      'Guest',
      'N',
      '1',
      '9',
      '8',
      '0',
      '800',
      'N',
    ]);
    expect(output, contains('Enter a whole number from 1 to 8'));
    expect(output, contains('Rental hours: 8'));
  });

  test(
    'Collections use the charged amount after discount and service',
    () async {
      final output = await runBooking([
        'Guest',
        'Y',
        '1',
        '1',
        '0',
        '100',
        'N',
      ]);
      expect(output, contains('Amount payable: PHP 69.23'));
      expect(output, contains('Net collections: PHP 69.23'));
    },
  );
}
