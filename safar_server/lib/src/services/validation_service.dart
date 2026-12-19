import '../generated/protocol.dart';

/// Shared input validation helpers throwing structured [SafarException]s.
class SafarValidation {
  const SafarValidation._();

  static final RegExp _emailPattern = RegExp(
    r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
  );

  static String requireText(
    String value,
    String fieldName, {
    int minLength = 2,
    int maxLength = 140,
  }) {
    final trimmed = value.trim();
    if (trimmed.length < minLength || trimmed.length > maxLength) {
      throw SafarException(
        code: 'INVALID_INPUT',
        message:
            '$fieldName must be between $minLength and $maxLength characters.',
      );
    }
    return trimmed;
  }

  static String validateEmail(String email) {
    final normalized = email.trim().toLowerCase();
    if (!_emailPattern.hasMatch(normalized)) {
      throw SafarException(
        code: 'INVALID_INPUT',
        message: 'Enter a valid email address.',
      );
    }
    return normalized;
  }

  static String validatePassword(String password) {
    if (password.length < 6 || password.length > 128) {
      throw SafarException(
        code: 'INVALID_INPUT',
        message: 'Password must be between 6 and 128 characters.',
      );
    }
    return password;
  }

  static void validateSeats(int seats, {String fieldName = 'Seats', int min = 1, int max = 8}) {
    if (seats < min || seats > max) {
      throw SafarException(
        code: 'INVALID_INPUT',
        message: '$fieldName must be between $min and $max.',
      );
    }
  }

  static void validateFlexibleMinutes(int minutes) {
    if (minutes < 0 || minutes > 180) {
      throw SafarException(
        code: 'INVALID_INPUT',
        message: 'Flexible minutes must be between 0 and 180.',
      );
    }
  }

  static void validateDetourKm(double km) {
    if (km.isNaN || km.isInfinite || km < 0 || km > 30) {
      throw SafarException(
        code: 'INVALID_INPUT',
        message: 'Maximum detour must be between 0 and 30 km.',
      );
    }
  }

  static void validateCoordinates(double? lat, double? lng, String label) {
    if (lat == null && lng == null) return;
    if (lat == null || lng == null) {
      throw SafarException(
        code: 'INVALID_INPUT',
        message: 'Both latitude and longitude must be provided for $label.',
      );
    }
    if (lat < -90 || lat > 90 || lng < -180 || lng > 180) {
      throw SafarException(
        code: 'INVALID_INPUT',
        message: 'Coordinates out of valid range for $label.',
      );
    }
  }

  static void validateDistinctLocations(String pickup, String destination) {
    if (pickup.trim().toLowerCase() == destination.trim().toLowerCase()) {
      throw SafarException(
        code: 'INVALID_INPUT',
        message: 'Pickup location and destination must be different.',
      );
    }
  }

  static void validateRating(double rating) {
    if (rating.isNaN || rating < 0.0 || rating > 5.0) {
      throw SafarException(
        code: 'INVALID_INPUT',
        message: 'Rating must be between 0.0 and 5.0.',
      );
    }
  }

  /// Returns true if [vehicleType] represents a bike, scooter, or two-wheeler.
  static bool isTwoWheelerType(String vehicleType) {
    final v = vehicleType.trim().toLowerCase();
    return v.contains('bike') ||
        v.contains('two-wheeler') ||
        v.contains('two wheeler') ||
        v.contains('scooter') ||
        v.contains('motorcycle') ||
        v.contains('moped');
  }

  /// Maximum passenger capacity allowed for [vehicle] (1 pillion for bikes).
  static int maxPassengerCapacityForVehicle(Vehicle vehicle) {
    if (isTwoWheelerType(vehicle.vehicleType)) {
      return 1;
    }
    return vehicle.totalSeats;
  }
}
