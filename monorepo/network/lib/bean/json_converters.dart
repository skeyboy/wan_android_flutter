import 'package:json_annotation/json_annotation.dart';

/// Converts the primitive values returned by WanAndroid to a [bool].
///
/// The API uses both JSON booleans and numeric/string `0` and `1` values.
class BoolConverter implements JsonConverter<bool, Object?> {
  const BoolConverter();

  @override
  bool fromJson(Object? json) {
    if (json == null) return false;
    if (json is bool) return json;
    if (json is num) {
      if (json == 1) return true;
      if (json == 0) return false;
    }
    if (json is String) {
      switch (json.trim().toLowerCase()) {
        case '1':
        case 'true':
          return true;
        case '0':
        case 'false':
          return false;
      }
    }
    throw FormatException('Expected a boolean or 0/1, got $json');
  }

  @override
  Object? toJson(bool object) => object;
}

/// Converts JSON numbers and numeric strings to an [int].
class IntConverter implements JsonConverter<int, Object?> {
  const IntConverter();

  @override
  int fromJson(Object? json) {
    if (json == null) return 0;
    if (json is int) return json;
    if (json is num) return json.toInt();
    if (json is String) {
      final value = json.trim();
      return int.tryParse(value) ??
          double.tryParse(value)?.toInt() ??
          (throw FormatException('Expected an integer, got $json'));
    }
    throw FormatException('Expected an integer, got $json');
  }

  @override
  Object? toJson(int object) => object;
}

/// Converts an optional JSON number or numeric string to an [int].
class NullableIntConverter implements JsonConverter<int?, Object?> {
  const NullableIntConverter();

  @override
  int? fromJson(Object? json) =>
      json == null ? null : const IntConverter().fromJson(json);

  @override
  Object? toJson(int? object) => object;
}

/// Converts a list containing numeric strings to a list of integers.
class IntListConverter implements JsonConverter<List<int>, Object?> {
  const IntListConverter();

  @override
  List<int> fromJson(Object? json) {
    if (json == null) return <int>[];
    if (json is! List) {
      throw FormatException('Expected a list of integers, got $json');
    }
    return json.map((value) => const IntConverter().fromJson(value)).toList();
  }

  @override
  Object? toJson(List<int> object) => object;
}
