import 'dart:io';

class AddNumbers{
  int add(String numbers){
    if (numbers.isEmpty) return 0;

    String delimiter = ','; // Default delimiter is a comma

    // Split numbers using the specified delimiter and new lines
    List<int> numList = numbers
        .split(RegExp('[${RegExp.escape(delimiter)}\n]'))
        .where((e) => e.isNotEmpty) // Ensure we don't parse empty strings
        .map((e) => int.parse(e)) // Convert to integers
        .toList();

    return numList.fold(0, (a, b) => a + b);
  }
}

void main() {
  var calculator = AddNumbers(); // Create an instance of AddNumbers class
  print("Enter numbers:"); // Prompt user for input
  String? input = stdin.readLineSync() ?? ""; // Read user input

  try {
    int x = calculator.add(input);
    print("Sum: $x"); // Calculate and print sum
  } catch (e) {
    print(e); // Print error message if exception occurs
  }
}