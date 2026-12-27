# add_numbers

A string calculator written in Dart. It sums the numbers in a string and supports custom delimiters.

## Features

- Splits numbers on commas and new lines
- Accepts custom delimiters of any length, such as `//;\n1;2` or `//[***]\n1***2***3`
- Supports multiple custom delimiters, such as `//[*][%]\n1*2%3`
- Ignores numbers greater than 1000
- Throws an exception listing any negative numbers
- Tracks how many times `add()` was called

## Run

```bash
dart pub get
dart run lib/main.dart
```

## Test

```bash
dart test
```
