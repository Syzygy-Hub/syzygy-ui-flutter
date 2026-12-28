import 'package:syzygy_foundation_flutter/syzygy_foundation_flutter.dart';

/// Runs every rule on [value] and returns every message, in rule order. An
/// empty list means the value passed.
List<String> validationMessages<T>(
  T value,
  Iterable<ValidationRule<T>> rules,
) => [for (final rule in rules) ...rule.validate(value).messages];
