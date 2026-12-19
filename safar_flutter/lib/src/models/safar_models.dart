import 'package:safar_client/safar_client.dart';

/// Normalized 2D node & geographic coordinates representing a campus hub,
/// transit stop, or the user's live GPS location.
class CampusStop {
  final String id;
  final String name;
  final String area;

  /// Normalized map X coordinate in [0.0, 1.0].
  final double mapX;

  /// Normalized map Y coordinate in [0.0, 1.0].
  final double mapY;

  /// Real geographic latitude (WGS84).
  final double latitude;

  /// Real geographic longitude (WGS84).
  final double longitude;

  /// Approximate commuter demand count for UI preview indicators.
  final int activeCommuters;

  const CampusStop({
    required this.id,
    required this.name,
    required this.area,
    required this.mapX,
    required this.mapY,
    required this.latitude,
    required this.longitude,
    required this.activeCommuters,
  });

  bool get isCurrentGps => id == 'gps_current_location';

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'area': area,
    'mapX': mapX,
    'mapY': mapY,
    'latitude': latitude,
    'longitude': longitude,
    'activeCommuters': activeCommuters,
  };

  factory CampusStop.fromJson(Map<String, dynamic> json) => CampusStop(
    id: json['id'] as String,
    name: json['name'] as String,
    area: (json['area'] as String?) ?? 'Hyderabad',
    mapX: (json['mapX'] as num?)?.toDouble() ?? 0.5,
    mapY: (json['mapY'] as num?)?.toDouble() ?? 0.5,
    latitude: (json['latitude'] as num).toDouble(),
    longitude: (json['longitude'] as num).toDouble(),
    activeCommuters: (json['activeCommuters'] as num?)?.toInt() ?? 12,
  );
}

/// Vehicle category supported by SAFAR.
enum VehicleCategory {
  car,
  bike;

  String get label => this == VehicleCategory.bike ? 'Bike / Two-Wheeler' : 'Car';
  String get shortLabel => this == VehicleCategory.bike ? 'Bike' : 'Car';
}

/// Vehicle details associated with a student driver or rider.
class VehicleInfo {
  final int? backendVehicleId;
  final VehicleCategory category;
  final String model;
  final String color;
  final String plateNumber;
  final String fuelType;
  final int totalSeats;
  final bool helmetProvided;

  const VehicleInfo({
    this.backendVehicleId,
    this.category = VehicleCategory.car,
    required this.model,
    required this.color,
    required this.plateNumber,
    required this.fuelType,
    required this.totalSeats,
    this.helmetProvided = false,
  });

  bool get isBike => category == VehicleCategory.bike;

  VehicleInfo copyWith({
    int? backendVehicleId,
    VehicleCategory? category,
    String? model,
    String? color,
    String? plateNumber,
    String? fuelType,
    int? totalSeats,
    bool? helmetProvided,
  }) {
    return VehicleInfo(
      backendVehicleId: backendVehicleId ?? this.backendVehicleId,
      category: category ?? this.category,
      model: model ?? this.model,
      color: color ?? this.color,
      plateNumber: plateNumber ?? this.plateNumber,
      fuelType: fuelType ?? this.fuelType,
      totalSeats: totalSeats ?? this.totalSeats,
      helmetProvided: helmetProvided ?? this.helmetProvided,
    );
  }

  String get displaySummary =>
      '${category.shortLabel} • $color $model • $plateNumber';
}

/// Student profile & commuting preferences.
class StudentProfile {
  final String id;
  final String fullName;
  final String collegeEmail;
  final String collegeName;
  final String departmentYear;
  final double rating;
  final int completedTrips;
  final double totalPetrolSavedInr;
  final double co2SavedKg;
  final bool verifiedStudent;
  final bool acPreferred;
  final bool musicFriendly;
  final bool quietRide;
  final bool campusOnly;
  final String? profileImage;
  final VehicleInfo? vehicle;

  const StudentProfile({
    required this.id,
    required this.fullName,
    required this.collegeEmail,
    required this.collegeName,
    required this.departmentYear,
    required this.rating,
    required this.completedTrips,
    required this.totalPetrolSavedInr,
    required this.co2SavedKg,
    required this.verifiedStudent,
    required this.acPreferred,
    required this.musicFriendly,
    required this.quietRide,
    required this.campusOnly,
    this.profileImage,
    this.vehicle,
  });

  StudentProfile copyWith({
    String? fullName,
    String? collegeEmail,
    String? collegeName,
    String? departmentYear,
    bool? acPreferred,
    bool? musicFriendly,
    bool? quietRide,
    bool? campusOnly,
    String? profileImage,
    bool clearProfileImage = false,
    VehicleInfo? vehicle,
  }) {
    return StudentProfile(
      id: id,
      fullName: fullName ?? this.fullName,
      collegeEmail: collegeEmail ?? this.collegeEmail,
      collegeName: collegeName ?? this.collegeName,
      departmentYear: departmentYear ?? this.departmentYear,
      rating: rating,
      completedTrips: completedTrips,
      totalPetrolSavedInr: totalPetrolSavedInr,
      co2SavedKg: co2SavedKg,
      verifiedStudent: verifiedStudent,
      acPreferred: acPreferred ?? this.acPreferred,
      musicFriendly: musicFriendly ?? this.musicFriendly,
      quietRide: quietRide ?? this.quietRide,
      campusOnly: campusOnly ?? this.campusOnly,
      profileImage: clearProfileImage ? null : (profileImage ?? this.profileImage),
      vehicle: vehicle ?? this.vehicle,
    );
  }
}

/// A driver/rider's ride offer used in Explore, Offer Ride, and live DB results.
class RideOfferPreview {
  final String id;
  final int? backendRideId;
  final int? backendDriverId;
  final String driverName;
  final String driverCollege;
  final double driverRating;
  final int driverTrips;
  final bool verifiedVehicle;
  final VehicleInfo vehicle;
  final CampusStop pickup;
  final CampusStop destination;
  final List<CampusStop> waypoints;
  final DateTime departureTime;
  final int flexibilityMinutes;
  final int totalSeats;
  final int availableSeats;
  final double maxDetourKm;
  final double routeDistanceKm;
  final int estimatedDurationMin;
  final int estimatedTotalFuelInr;
  final int perSeatContributionInr;
  final List<String> tags;

  const RideOfferPreview({
    required this.id,
    this.backendRideId,
    this.backendDriverId,
    required this.driverName,
    required this.driverCollege,
    required this.driverRating,
    required this.driverTrips,
    required this.verifiedVehicle,
    required this.vehicle,
    required this.pickup,
    required this.destination,
    required this.waypoints,
    required this.departureTime,
    required this.flexibilityMinutes,
    required this.totalSeats,
    required this.availableSeats,
    required this.maxDetourKm,
    required this.routeDistanceKm,
    required this.estimatedDurationMin,
    required this.estimatedTotalFuelInr,
    required this.perSeatContributionInr,
    this.tags = const [],
  });

  RideOfferPreview copyWith({
    int? availableSeats,
  }) {
    return RideOfferPreview(
      id: id,
      backendRideId: backendRideId,
      backendDriverId: backendDriverId,
      driverName: driverName,
      driverCollege: driverCollege,
      driverRating: driverRating,
      driverTrips: driverTrips,
      verifiedVehicle: verifiedVehicle,
      vehicle: vehicle,
      pickup: pickup,
      destination: destination,
      waypoints: waypoints,
      departureTime: departureTime,
      flexibilityMinutes: flexibilityMinutes,
      totalSeats: totalSeats,
      availableSeats: availableSeats ?? this.availableSeats,
      maxDetourKm: maxDetourKm,
      routeDistanceKm: routeDistanceKm,
      estimatedDurationMin: estimatedDurationMin,
      estimatedTotalFuelInr: estimatedTotalFuelInr,
      perSeatContributionInr: perSeatContributionInr,
      tags: tags,
    );
  }
}

/// Search parameters entered by a passenger in Find Ride.
class RideSearchQuery {
  final CampusStop pickup;
  final CampusStop destination;
  final DateTime preferredDeparture;
  final int flexibilityMinutes;
  final int passengers;
  final VehicleCategory? vehicleFilter;

  const RideSearchQuery({
    required this.pickup,
    required this.destination,
    required this.preferredDeparture,
    required this.flexibilityMinutes,
    required this.passengers,
    this.vehicleFilter,
  });
}

/// Ranked matching result combining a [RideOfferPreview] with passenger-specific metrics.
class RideMatchPreview {
  final int? backendRequestId;
  final int? backendMatchId;
  final RideOfferPreview ride;
  final CampusStop passengerPickup;
  final CampusStop passengerDropoff;
  final int compatibilityScore;
  final int estimatedCostContributionInr;
  final int passengerCount;
  final DateTime estimatedPickupTime;
  final DateTime estimatedArrivalTime;
  final double detourKm;
  final List<String> matchReasons;
  final List<String> optimizedStops;
  final String explanation;
  final double co2SavedKg;

  const RideMatchPreview({
    this.backendRequestId,
    this.backendMatchId,
    required this.ride,
    required this.passengerPickup,
    required this.passengerDropoff,
    required this.compatibilityScore,
    required this.estimatedCostContributionInr,
    required this.passengerCount,
    required this.estimatedPickupTime,
    required this.estimatedArrivalTime,
    required this.detourKm,
    required this.matchReasons,
    this.optimizedStops = const [],
    this.explanation = '',
    required this.co2SavedKg,
  });
}

/// Lifecycle bucket for journeys shown in My Rides.
enum JourneyStatus {
  upcoming,
  pending,
  completed,
  cancelled,
}

/// Role in a given journey record.
enum JourneyRole {
  passenger,
  driver,
}

/// A user's booked or offered ride entry shown in My Rides and Confirmation.
class JourneyRecord {
  final String id;
  final int? backendRideId;
  final int? backendRequestId;
  final int? backendMatchId;
  final String bookingCode;
  final JourneyRole role;
  final JourneyStatus status;
  final bool isRejected;
  final RideMatchPreview match;
  final DateTime createdAt;
  final List<DriverJoinRequestView> incomingRequests;
  final List<User> confirmedPassengers;
  final MultiPassengerPlan? multiPassengerPlan;

  const JourneyRecord({
    required this.id,
    this.backendRideId,
    this.backendRequestId,
    this.backendMatchId,
    required this.bookingCode,
    required this.role,
    required this.status,
    this.isRejected = false,
    required this.match,
    required this.createdAt,
    this.incomingRequests = const [],
    this.confirmedPassengers = const [],
    this.multiPassengerPlan,
  });

  JourneyRecord copyWith({
    JourneyStatus? status,
    bool? isRejected,
    List<DriverJoinRequestView>? incomingRequests,
    List<User>? confirmedPassengers,
    MultiPassengerPlan? multiPassengerPlan,
  }) {
    return JourneyRecord(
      id: id,
      backendRideId: backendRideId,
      backendRequestId: backendRequestId,
      backendMatchId: backendMatchId,
      bookingCode: bookingCode,
      role: role,
      status: status ?? this.status,
      isRejected: isRejected ?? this.isRejected,
      match: match,
      createdAt: createdAt,
      incomingRequests: incomingRequests ?? this.incomingRequests,
      confirmedPassengers: confirmedPassengers ?? this.confirmedPassengers,
      multiPassengerPlan: multiPassengerPlan ?? this.multiPassengerPlan,
    );
  }
}
