import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'matching_engine.dart';

/// Shared helper to rebuild persisted [RideStop] rows whenever accepted
/// passengers change on a [Ride].
class RideStopService {
  const RideStopService._();

  /// Replaces all [RideStop] rows for [ride] inside [transaction] using
  /// currently accepted [RideMatch] records and returns the new ordered stops.
  static Future<List<RideStop>> rebuildStops(
    Session session,
    Ride ride, {
    Transaction? transaction,
  }) async {
    final rideId = ride.id;
    if (rideId == null) return const [];

    await RideStop.db.deleteWhere(
      session,
      where: (t) => t.rideId.equals(rideId),
      transaction: transaction,
    );

    final acceptedMatches = await RideMatch.db.find(
      session,
      where: (t) =>
          t.rideId.equals(rideId) & t.status.equals(RideMatchStatus.accepted),
      transaction: transaction,
    );

    final requestIds = acceptedMatches
        .map((m) => m.passengerRequestId)
        .whereType<int>()
        .toSet();

    final requests = requestIds.isEmpty
        ? <PassengerRequest>[]
        : await PassengerRequest.db.find(
            session,
            where: (t) => t.id.inSet(requestIds),
            transaction: transaction,
          );

    final optimized = SafarMatchingEngine.optimizeSharedRoute(
      ride: ride,
      requests: requests,
    );

    final inserted = <RideStop>[];
    for (final stop in optimized.stops) {
      inserted.add(
        await RideStop.db.insertRow(
          session,
          stop.copyWith(rideId: rideId),
          transaction: transaction,
        ),
      );
    }
    return inserted;
  }
}
