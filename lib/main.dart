import 'dart:io';

String read(String prompt) {
  stdout.write(prompt);
  final line = stdin.readLineSync();
  if (line == null) exit(0);
  return line.trim();
}

bool readYesNo(String prompt) {
  while (true) {
    final answer = read(prompt).toUpperCase();
    if (answer == 'Y' || answer == 'N') return answer == 'Y';
    print('Enter Y or N.');
  }
}

int? readBikeCode() {
  stdout.write('Enter a bike code: ');
  final line = stdin.readLineSync();
  if (line == null) exit(0);
  return int.tryParse(line.trim());
}

int? hourlyRate(int? code) {
  switch (code) {
    case 1:
      return 7000;
    case 2:
      return 12000; // Check this rate against the brief.
    default:
      return null;
  }
}

int discountRate(bool staff) => staff ? 8 : 0;

String money(num cents) => 'PHP ${(cents / 100).toStringAsFixed(2)}';

double readCash(int payable) {
  while (true) {
    final cash = double.tryParse(read('Cash payment: '));
    if (cash != null && cash.isFinite && cash >= payable / 100)
      return cash; // A parsed amount can still be invalid.
    print('Enter a valid payment at least equal to ${money(payable)}.');
  }
}

void main() {
  var bookings = 0;
  var bikes = 0;
  var rentalHours = 0;
  var grossRentals = 0;
  var discounts = 0;
  var serviceCharges = 0;
  var collections = 0;
  var highest = 0;

  do {
    var customer = read('Customer name: ');
    while (customer.isEmpty) {
      customer = read('Enter a nonblank customer name: ');
    }
    final staff = readYesNo('Staff pass? (Y/N): ');
    var bikeCount = 0;
    var hoursBooked = 0;
    var gross = 0;

    while (true) {
      print('Rental menu');
      // TODO: Display each bike code, name, and hourly rate from the brief.
      print('1 Standard PHP 70.00');
      print('2 Cargo PHP 120.00');
      print('0 Finish booking');
      final code = readBikeCode();
      if (code == 0) break;
      final rate = hourlyRate(code);
      if (rate == null) {
        print('Invalid bike code.');
        continue;
      }
      var hours = int.tryParse(read('Hours: '));
      while (hours == null || hours < 1 || hours > 8) {
        hours = int.tryParse(read('Enter a whole number from 1 to 8: '));
      }
      bikeCount++;
      hoursBooked += hours;
      gross += rate * hours;
    }

    if (bikeCount > 0) {
      final rate = discountRate(staff);
      final discount = (gross * rate + 50) ~/ 100;
      final net = gross - discount;
      final service = (net * 75 + 500) ~/ 1000;
      final payable = net + service;
      final cash = readCash(payable);

      // TODO: Count this booking after payment succeeds.
      bookings++;
      bikes += bikeCount;
      rentalHours += hoursBooked;
      grossRentals += gross;
      discounts += discount;
      serviceCharges += service;
      collections += payable;
      if (payable > highest) highest = payable;

      print('\nBooking $bookings | $customer');
      print('Bikes: $bikeCount');
      print('Rental hours: $hoursBooked');
      print('Gross: ${money(gross)}');
      print('Discount: ${money(discount)}');
      print('Service charge: ${money(service)}');
      print('Amount payable: ${money(payable)}');
      print('Cash: PHP ${cash.toStringAsFixed(2)}');
      print('Change: PHP ${(cash - payable / 100).toStringAsFixed(2)}');
    } else {
      print('Booking cancelled.');
    }
  } while (readYesNo('Process another customer? (Y/N): '));

  final average = bookings == 0 ? 0 : (collections / bookings).round();
  print('\nDAILY RENTAL REPORT');
  print('Paid bookings: $bookings');
  print('Bikes: $bikes');
  print('Rental hours: $rentalHours');
  print('Gross: ${money(grossRentals)}');
  print('Discounts: ${money(discounts)}');
  print('Service charges: ${money(serviceCharges)}');
  print('Net collections: ${money(collections)}');
  print('Average: ${money(average)}');
  print('Highest: ${money(highest)}');
}
