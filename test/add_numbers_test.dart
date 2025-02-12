import 'package:test/test.dart';
import 'package:add_numbers/main.dart';

void main(){
  final addNumbers = AddNumbers();
  test('returns 0 for an empty string', () {
    expect(addNumbers.add(''), equals(0));
  });
}