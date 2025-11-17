// lib/features/calendar/data/datasources/local/exceptions.dart

/// Exception thrown when local data is corrupted and cannot be parsed
class LocalDataCorruptionException implements Exception {
  final String message;
  final String? entityId;
  final String? entityType;
  final dynamic originalError;
  final StackTrace? stackTrace;

  LocalDataCorruptionException(
    this.message, {
    this.entityId,
    this.entityType,
    this.originalError,
    this.stackTrace,
  });

  @override
  String toString() {
    final buffer = StringBuffer('LocalDataCorruptionException: $message');

    if (entityType != null) {
      buffer.write('\nEntity Type: $entityType');
    }

    if (entityId != null) {
      buffer.write('\nEntity ID: $entityId');
    }

    if (originalError != null) {
      buffer.write('\nOriginal Error: $originalError');
    }

    return buffer.toString();
  }
}

/// Exception thrown when JSON parsing fails
class JsonParseException implements Exception {
  final String message;
  final String fieldName;
  final String? rawJson;
  final dynamic originalError;

  JsonParseException(
    this.message, {
    required this.fieldName,
    this.rawJson,
    this.originalError,
  });

  @override
  String toString() {
    final buffer = StringBuffer('JsonParseException: $message');
    buffer.write('\nField: $fieldName');

    if (rawJson != null && rawJson!.length < 200) {
      buffer.write('\nRaw JSON: $rawJson');
    } else if (rawJson != null) {
      buffer.write('\nRaw JSON: ${rawJson!.substring(0, 200)}...');
    }

    if (originalError != null) {
      buffer.write('\nOriginal Error: $originalError');
    }

    return buffer.toString();
  }
}
