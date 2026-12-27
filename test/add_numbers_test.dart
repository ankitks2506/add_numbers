import 'package:test/test.dart';
import 'package:add_numbers/main.dart';

void main() {
  final addNumbers = AddNumbers();
  test('returns 0 for an empty string', () {
    expect(addNumbers.add(''), equals(0));
  });

  test('returns the number itself if one number is provided', () {
    expect(addNumbers.add('1'), equals(1));
  });

  test('returns the sum of two numbers', () {
    expect(addNumbers.add('1,2'), equals(3));
  });

  test('handles new line as a delimiter', () {
    expect(addNumbers.add('1\n2,3'), equals(6));
  });

  test('supports custom delimiters', () {
    expect(addNumbers.add('//;\n1;2'), equals(3));
  });

  test('supports custom delimiters', () {
    expect(addNumbers.add('//;1;2'), equals(3));
  });

  test('throws an exception when negative numbers are given', () {
    expect(() => addNumbers.add('1,-2,3,-4'), throwsA(isA<Exception>()));
  });

  test('includes all negative numbers in the exception message', () {
    try {
      addNumbers.add('1,-2,3,-4');
    } catch (e) {
      expect(e.toString(), contains('-2,-4'));
    }
  });

  test('Ignores numbers greater than 1000', () {
    expect(addNumbers.add("2,1001"), equals(2));
  });

  test('Supports any length delimiter with brackets', () {
    expect(addNumbers.add("//[***]\n1***2***3"), equals(6));
  });

  test('Supports any length delimiter without brackets', () {
    expect(addNumbers.add("//***\n1***2***3"), equals(6));
  });

  test('Supports multiple delimiter with brackets', () {
    expect(addNumbers.add("//[*][%]\n1*2%3"), equals(6));
  });

  test('Supports multiple delimiters of any length with brackets', () {
    expect(addNumbers.add("//[***][%]\n1***2%3"), equals(6));
  });
}
