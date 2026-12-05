void requireNonEmpty(String name, String value) {
  if (value.trim().isEmpty) {
    throw ArgumentError.value(value, name, 'Must not be empty.');
  }
}

void requireFinite(String name, num value) {
  if (!value.isFinite) {
    throw ArgumentError.value(value, name, 'Must be finite.');
  }
}

void requirePositive(String name, num value) {
  requireFinite(name, value);
  if (value <= 0) {
    throw ArgumentError.value(value, name, 'Must be greater than zero.');
  }
}

void requireNonNegative(String name, num value) {
  requireFinite(name, value);
  if (value < 0) {
    throw ArgumentError.value(value, name, 'Must not be negative.');
  }
}
