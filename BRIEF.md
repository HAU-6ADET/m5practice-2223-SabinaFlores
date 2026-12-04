# Campus Bike Hire Major Activity

The campus bike desk already has a Dart console app that accepts bookings and prints receipts. Run the starter and finish the menu and bike-code input, then repair rates, validation, payment, and the daily report. You have two hours. This individual major activity is worth 50 points.

[Open the activity setup guide](https://github.com/HAU-6ADET/campus-bike-hire-practice-template/blob/main/SETUP.md) once the instructor grants access. Open lib/main.dart and run the starter before editing it.

## Allowed tools and resources

- **Allowed.** Use Visual Studio Code to edit your own code and its integrated terminal to run Dart and Git. Use GitHub only to open the assigned starter, work in your own private activity repository, push your work, and copy your commit link. You may consult the supplied Dart syntax reference.

- **Canvas.** Use Canvas only to read the activity instructions and submit your GitHub commit URL.

- **Prohibited.** No web searches, external documentation, other repositories, chat apps, help from other people, or copied code. Disable GitHub Copilot and any other AI or code-generation extensions before you start. Do not use ChatGPT or other AI tools. Work individually.

## Build it in this order

1. Make the menu usable first. Fill in the two bike rows and write the bike-code input. Enter a valid code and check that the app asks for hours. Until this works, the starter closes the booking and the later checks cannot run.
2. Fix the rate and hours. Check that one hour of Cargo costs PHP 120.00 before discounts or service charges. Verify that eight hours works and nine hours asks again.
3. Fix cash validation. Run a booking and try NaN, Infinity, or a cash amount below the total before entering valid cash. Only the valid payment should print a receipt.
4. Fix the paid-booking count and daily collections. Use the receipt amount payable for net collections and check that cancellation changes neither total.

## Quick checkpoint

For a regular customer hiring a Standard bike for one hour, enter PHP 80.00 cash. Gross is PHP 70.00, service charge PHP 5.25, payable PHP 75.25, and change PHP 4.75. A paid booking increases the count by one and collections by PHP 75.25.

## Definition of done

- The menu shows both bike types, their codes and rates, and a valid code proceeds to hours.
- Cargo uses the rate in the table, and hours outside 1 to 8 are rejected.
- Invalid cash retries, and a paid booking prints exactly one receipt.
- The two sample bookings show two paid transactions and PHP 332.39 in net collections. A cancelled-only session shows zero.
- Run dart test, push your working lib/main.dart, and submit the exact GitHub commit URL in Canvas.

Start with the menu check in dart test. Fix and rerun one behavior at a time. If a repair is unfinished at the deadline, submit the best runnable commit you have so it can receive partial credit.

## What to repair

1. Fill in the menu with the codes, bike names, and hourly rates from the table. Follow the customer-name prompt as a pattern, then write the bike-code prompt and numeric parsing. Complete this step first so you can enter a rental line.
2. Compare the Cargo charge with the rental menu and correct the rate.
3. Reject invalid, nonfinite, and insufficient payments, and keep asking until payment is valid.
4. Finish the booking counter. Cancelled bookings should leave it unchanged.
5. Retry rental durations above eight hours.
6. Add each paid booking's amount payable to net collections.

## Rental menu

| Code | Bike | Rate per hour |
| --- | --- | --- |
| 1 | Standard | PHP 70.00 |
| 2 | Cargo | PHP 120.00 |
| 0 | Finish booking |  |

## How the finished app should behave

1. Read the customer's nonblank name and staff pass status. Accept Y or N regardless of case and trim surrounding spaces.
2. Show the menu and use a switch to select the bike type. For each rental line, ask for a whole number of hours from 1 to 8. A customer can hire more than one bike, including two of the same type. Keep valid lines when you retry an invalid entry.
3. Code 0 ends the booking. If no rentals were entered, cancel the booking and skip payment. Otherwise, add the rental charges to get the gross amount, then apply an 8% discount for staff pass holders. Regular customers pay the full rental amount. Round the discount to centavos. Subtract it from the gross amount, then add a service charge of 7.5% of the discounted amount. Round the service charge to centavos before adding it.
4. Read a cash payment. Retry nonnumeric, nonfinite, or insufficient amounts. Each retry replaces the previous attempt. Once payment is valid, compute change and print a numbered receipt. Include the customer, bike count, total hours, gross amount, discount, service charge, amount payable, cash, and change. Show money to two decimal places.
5. After payment or cancellation, ask whether to process another customer. Retry answers other than Y or N. Start each new booking with fresh per-customer totals.

## Close the desk

Show the number of paid bookings, bike count, rental hours, gross amount, discounts, service charges, net collections, average amount payable, and highest amount payable. Collections use the amount charged, and cash tendered appears on the receipt. Show zero for every total if no bookings were paid.

## Check your program

- A staff customer hires a standard bike for two hours and a cargo bike for one hour. The gross is PHP 260.00, the discount is PHP 20.80, the service charge is PHP 17.94, and the amount payable is PHP 257.14. With PHP 300.00 cash, change is PHP 42.86.
- A regular customer hires a standard bike for one hour and pays PHP 75.25. After both bookings, the report shows two paid bookings, three bikes, four rental hours, PHP 330.00 gross, PHP 20.80 in discounts, PHP 23.19 in service charges, and PHP 332.39 collected. The average is PHP 166.20 and the highest payable is PHP 257.14.
- Try code 0 on an empty booking, a bike code of 9, a duration of 0, and payments of NaN and PHP 1.00. Retry valid input and check that only a paid booking changes the daily totals.
- Try one booking with a staff pass and one without. Close a fresh session after cancelling the first booking.

Use Dart console input, numeric parsing, a switch, conditionals, loops, and running totals. Run your checks in the VS Code terminal.

## How it is graded

| Criterion | Points | Evidence |
| --- | ---: | --- |
| Menu and code input | 5 | Displays the bike codes, names, and rates and reads a numeric bike code. |
| Cargo rate | 5 | Uses the stated hourly rate and calculates the rental line correctly. |
| Payment validation | 5 | Retries invalid, nonfinite, or insufficient payments. |
| Paid-booking counter | 5 | Numbers receipts and counts only paid bookings. |
| Duration validation | 5 | Accepts 1 to 8 whole hours and retries invalid durations. |
| Net collections | 5 | Adds the amount payable for each paid booking. |
| Readability | 10 | Uses clear names, consistent formatting, and readable prompts. |
| Organization | 10 | Keeps the booking, payment, and reporting logic easy to follow and preserves the starter behavior outside the repairs. |
| **Total** | **50** | |

## Submit your exact commit

Open the finished commit in your private activity repository on GitHub. Copy the full URL containing /commit/ and submit it using Website URL in Canvas.
