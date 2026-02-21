import 'package:freezed_annotation/freezed_annotation.dart';

class DoubleJsonConverter implements JsonConverter<double, Object?> {
  const DoubleJsonConverter();

  @override
  double fromJson(Object? json) {
    if (json == null) return 0.0;

    if (json is num) return json.toDouble();

    if (json is String) {
      // Support "7301700.000", "2850.00", etc.
      return double.tryParse(json) ?? 0.0;
    }

    throw FormatException('Invalid double value: $json');
  }

  @override
  Object toJson(double object) => object;
}
