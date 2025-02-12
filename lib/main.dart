import 'dart:io';

class AddNumbers{
  int add(String numbers){
    if (numbers.isEmpty) return 0;

    String delimiter = ','; // Default delimiter is a comma

    // Check if a custom delimiter is defined at the start
    RegExp customDelimiterPattern = RegExp(r'^//(.+?)(?:\n|(?=\d))');
    var match = customDelimiterPattern.firstMatch(numbers);
    if (match != null) {
      delimiter = match.group(1)!; // Extract custom delimiter
      numbers = numbers.substring(match.end); // Extract the numbers part
    }


    // Split numbers using the specified delimiter and new lines
    List<int> numList = numbers
        .split(RegExp('[${RegExp.escape(delimiter)}\n]'))
        .where((e) => e.isNotEmpty) // Ensure we don't parse empty strings
        .map((e) => int.parse(e)) // Convert to integers
        .toList();

    print("Parsed numbers list: $numList"); // Debugging log

    // Filter out negative numbers
    List<int> negatives = numList.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception('Negative numbers are not allowed : ${negatives.join(',')}');
    }

    return numList.fold(0, (a, b) => a + b);
  }
}

void main() {
  var calculator = AddNumbers(); // Create an instance of AddNumbers class
  print("Enter numbers:"); // Prompt user for input
  String? input = stdin.readLineSync() ?? ""; // Read user input

  try {
    int sum = calculator.add(input); //Followed proper naming conventions
    print("Sum: $sum"); // Calculate and print sum
  } catch (e) {
    print(e); // Print error message if exception occurs
  }
}