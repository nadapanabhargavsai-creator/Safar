import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_service.dart';
import '../services/validation_service.dart';

/// Manages student driver vehicles with strict ownership checks.
class VehicleEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Adds a vehicle owned by the authenticated student.
  Future<Vehicle> addVehicle(
    Session session,
    String vehicleType,
    String vehicleModel,
    String registrationNumber,
    int totalSeats,
  ) async {
    final callerId = SafarAuthService.requireUserId(session);
    final cleanType = SafarValidation.requireText(
      vehicleType,
      'Vehicle type',
      maxLength: 40,
    );
    final cleanModel = SafarValidation.requireText(
      vehicleModel,
      'Vehicle model',
      maxLength: 80,
    );
    final cleanReg = SafarValidation.requireText(
      registrationNumber,
      'Registration number',
      minLength: 4,
      maxLength: 32,
    ).toUpperCase();
    SafarValidation.validateSeats(totalSeats, fieldName: 'Total seats', max: 8);
    if (SafarValidation.isTwoWheelerType(cleanType) && totalSeats > 2) {
      throw SafarException(
        code: 'INVALID_INPUT',
        message:
            'Two-wheelers support at most 2 total seats (rider + 1 pillion).',
      );
    }

    final existingReg = await Vehicle.db.findFirstRow(
      session,
      where: (t) => t.registrationNumber.equals(cleanReg),
    );
    if (existingReg != null) {
      throw SafarException(
        code: 'CONFLICT',
        message: 'A vehicle with registration $cleanReg is already registered.',
      );
    }

    final vehicle = await Vehicle.db.insertRow(
      session,
      Vehicle(
        ownerId: callerId,
        vehicleType: cleanType,
        vehicleModel: cleanModel,
        registrationNumber: cleanReg,
        totalSeats: totalSeats,
        createdAt: DateTime.now().toUtc(),
      ),
    );
    session.log('Added vehicle id=${vehicle.id} for user=$callerId');
    return vehicle;
  }

  /// Lists all vehicles owned by the authenticated user.
  Future<List<Vehicle>> getUserVehicles(Session session) async {
    final callerId = SafarAuthService.requireUserId(session);
    return Vehicle.db.find(
      session,
      where: (t) => t.ownerId.equals(callerId),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  /// Updates an existing vehicle owned by the authenticated user.
  Future<Vehicle> updateVehicle(
    Session session,
    int vehicleId, {
    String? vehicleType,
    String? vehicleModel,
    String? registrationNumber,
    int? totalSeats,
  }) async {
    final vehicle = await Vehicle.db.findById(session, vehicleId);
    if (vehicle == null) {
      throw SafarException(
        code: 'NOT_FOUND',
        message: 'Vehicle not found.',
      );
    }
    SafarAuthService.requireOwnership(session, vehicle.ownerId, 'vehicle');

    String updatedReg = vehicle.registrationNumber;
    if (registrationNumber != null) {
      updatedReg = SafarValidation.requireText(
        registrationNumber,
        'Registration number',
        minLength: 4,
        maxLength: 32,
      ).toUpperCase();
      if (updatedReg != vehicle.registrationNumber) {
        final conflict = await Vehicle.db.findFirstRow(
          session,
          where: (t) => t.registrationNumber.equals(updatedReg),
        );
        if (conflict != null) {
          throw SafarException(
            code: 'CONFLICT',
            message: 'Registration $updatedReg is already in use.',
          );
        }
      }
    }

    int updatedSeats = vehicle.totalSeats;
    final nextType = vehicleType != null
        ? SafarValidation.requireText(vehicleType, 'Vehicle type', maxLength: 40)
        : vehicle.vehicleType;
    if (totalSeats != null) {
      SafarValidation.validateSeats(
        totalSeats,
        fieldName: 'Total seats',
        max: 8,
      );
      if (SafarValidation.isTwoWheelerType(nextType) && totalSeats > 2) {
        throw SafarException(
          code: 'INVALID_INPUT',
          message:
              'Two-wheelers support at most 2 total seats (rider + 1 pillion).',
        );
      }
      final activeRides = await Ride.db.find(
        session,
        where: (t) =>
            t.vehicleId.equals(vehicleId) &
            (t.status.equals(RideStatus.active) |
                t.status.equals(RideStatus.full)),
      );
      for (final r in activeRides) {
        if (r.availableSeats > totalSeats ||
            (SafarValidation.isTwoWheelerType(nextType) &&
                r.availableSeats > 1)) {
          throw SafarException(
            code: 'CAPACITY_CONFLICT',
            message:
                'Cannot set total seats below available seats on active ride #${r.id}.',
          );
        }
      }
      updatedSeats = totalSeats;
    }

    return Vehicle.db.updateRow(
      session,
      vehicle.copyWith(
        vehicleType: nextType,
        vehicleModel: vehicleModel != null
            ? SafarValidation.requireText(vehicleModel, 'Vehicle model', maxLength: 80)
            : vehicle.vehicleModel,
        registrationNumber: updatedReg,
        totalSeats: updatedSeats,
      ),
    );
  }
}
