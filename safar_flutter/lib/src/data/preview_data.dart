import 'dart:math' as math;

import '../models/safar_models.dart';
import '../services/location_service.dart';

/// Clearly labelled Hyderabad UI preview dataset used until live Serverpod
/// ride endpoints are wired in full integration.
class SafarPreviewData {
  const SafarPreviewData._();

  static const String previewLabel = 'UI PREVIEW DATA';

  /// Primary Hyderabad student & transit hubs projected accurately onto the
  /// normalized map canvas (`lat` 17.33..17.52 -> Y, `lng` 78.31..78.57 -> X).
  static const List<CampusStop> stops = [
    CampusStop(
      id: 'kukatpally',
      name: 'Kukatpally (KPHB)',
      area: 'KPHB Phase 1 & Metro',
      mapX: 0.36,
      mapY: 0.22,
      latitude: 17.4948,
      longitude: 78.3996,
      activeCommuters: 42,
    ),
    CampusStop(
      id: 'jntuh',
      name: 'JNTUH Kukatpally',
      area: 'JNTU Main Campus Gate',
      mapX: 0.30,
      mapY: 0.26,
      latitude: 17.4933,
      longitude: 78.3914,
      activeCommuters: 38,
    ),
    CampusStop(
      id: 'miyapur',
      name: 'Miyapur Metro Hub',
      area: 'Miyapur X Roads',
      mapX: 0.19,
      mapY: 0.20,
      latitude: 17.4968,
      longitude: 78.3614,
      activeCommuters: 27,
    ),
    CampusStop(
      id: 'kondapur',
      name: 'Kondapur',
      area: 'Botanical Garden Corridor',
      mapX: 0.22,
      mapY: 0.40,
      latitude: 17.4622,
      longitude: 78.3568,
      activeCommuters: 25,
    ),
    CampusStop(
      id: 'hitec_city',
      name: 'HITEC City (Madhapur)',
      area: 'Cyber Towers & Mindspace',
      mapX: 0.31,
      mapY: 0.50,
      latitude: 17.4435,
      longitude: 78.3772,
      activeCommuters: 46,
    ),
    CampusStop(
      id: 'gachibowli',
      name: 'Gachibowli (IIIT-H)',
      area: 'IIIT Hyderabad & ISB Road',
      mapX: 0.18,
      mapY: 0.54,
      latitude: 17.4401,
      longitude: 78.3489,
      activeCommuters: 35,
    ),
    CampusStop(
      id: 'cbit',
      name: 'CBIT Gandipet',
      area: 'Gandipet Campus Gate',
      mapX: 0.10,
      mapY: 0.72,
      latitude: 17.3917,
      longitude: 78.3195,
      activeCommuters: 29,
    ),
    CampusStop(
      id: 'ameerpet',
      name: 'Ameerpet Metro',
      area: 'Metro Interchange Hub',
      mapX: 0.54,
      mapY: 0.52,
      latitude: 17.4375,
      longitude: 78.4483,
      activeCommuters: 33,
    ),
    CampusStop(
      id: 'banjara_hills',
      name: 'Banjara Hills',
      area: 'Road No. 12 Corridor',
      mapX: 0.44,
      mapY: 0.60,
      latitude: 17.4239,
      longitude: 78.4138,
      activeCommuters: 21,
    ),
    CampusStop(
      id: 'secunderabad',
      name: 'Secunderabad Junction',
      area: 'Railway & Metro Hub',
      mapX: 0.70,
      mapY: 0.48,
      latitude: 17.4399,
      longitude: 78.4983,
      activeCommuters: 31,
    ),
    CampusStop(
      id: 'osmania',
      name: 'Osmania University',
      area: 'Tarnaka Main Campus',
      mapX: 0.80,
      mapY: 0.60,
      latitude: 17.4184,
      longitude: 78.5287,
      activeCommuters: 36,
    ),
    CampusStop(
      id: 'uppal',
      name: 'Uppal Metro Hub',
      area: 'East Hyderabad Corridor',
      mapX: 0.89,
      mapY: 0.68,
      latitude: 17.3984,
      longitude: 78.5583,
      activeCommuters: 22,
    ),
    CampusStop(
      id: 'dilsukhnagar',
      name: 'Dilsukhnagar',
      area: 'South-East Metro Hub',
      mapX: 0.78,
      mapY: 0.82,
      latitude: 17.3688,
      longitude: 78.5247,
      activeCommuters: 24,
    ),
    CampusStop(
      id: 'lb_nagar',
      name: 'LB Nagar',
      area: 'Inner Ring Road Junction',
      mapX: 0.88,
      mapY: 0.90,
      latitude: 17.3457,
      longitude: 78.5522,
      activeCommuters: 28,
    ),
    CampusStop(
      id: 'cmrec',
      name: 'CMREC Kandlakoya',
      area: 'CMR Engineering College, Medchal Rd',
      mapX: 0.62,
      mapY: 0.08,
      latitude: 17.6048,
      longitude: 78.4867,
      activeCommuters: 54,
    ),
  ];

  /// Additional Hyderabad localities resolved smoothly when searched by name.
  static const Map<String, ({double lat, double lng, String area})>
      _extraHyderabadLocalities = {
    'kukatpally housing board': (lat: 17.4932, lng: 78.4018, area: 'KPHB Colony, Kukatpally'),
    'kphb phase 3': (lat: 17.4896, lng: 78.3965, area: 'KPHB Phase 3, Kukatpally'),
    'kphb phase 9': (lat: 17.4847, lng: 78.3902, area: 'KPHB Phase 9, Kukatpally'),
    'kukatpally y junction': (lat: 17.4792, lng: 78.4145, area: 'Kukatpally Metro Corridor'),
    'nexus mall kukatpally': (lat: 17.4849, lng: 78.3889, area: 'Forum / Nexus Mall, KPHB'),
    'jntu metro station': (lat: 17.4987, lng: 78.3888, area: 'Red Line Metro, Kukatpally'),
    'kandlakoya': (lat: 17.6048, lng: 78.4867, area: 'CMREC Corridor, Medchal Rd'),
    'cmr technical campus': (lat: 17.6019, lng: 78.4862, area: 'Kandlakoya, Medchal Rd'),
    'cmr institute of technology': (lat: 17.6054, lng: 78.4859, area: 'Kandlakoya, Medchal Rd'),
    'medchal': (lat: 17.6297, lng: 78.4814, area: 'Medchal Bus & Rail Hub'),
    'gundlapochampally': (lat: 17.5680, lng: 78.4712, area: 'Gundlapochampally, Medchal'),
    'maisammaguda': (lat: 17.5588, lng: 78.4513, area: 'Maisammaguda, Kompally'),
    'suchitra': (lat: 17.5032, lng: 78.4774, area: 'Suchitra X Roads, Secunderabad'),
    'bowenpally': (lat: 17.4706, lng: 78.4748, area: 'Bowenpally, Secunderabad'),
    'balanagar': (lat: 17.4682, lng: 78.4488, area: 'Balanagar Metro, Hyderabad'),
    'jeedimetla': (lat: 17.5150, lng: 78.4570, area: 'Jeedimetla, Hyderabad'),
    'chintal': (lat: 17.5038, lng: 78.4572, area: 'Chintal, Hyderabad'),
    'bahadurpally': (lat: 17.5476, lng: 78.4264, area: 'Bahadurpally X Roads'),
    'madhapur': (lat: 17.4486, lng: 78.3908, area: 'Madhapur, Hyderabad'),
    'raidurg': (lat: 17.4422, lng: 78.3770, area: 'Raidurg Metro, HITEC City'),
    'mindspace': (lat: 17.4416, lng: 78.3812, area: 'Mindspace IT Park, Madhapur'),
    'kothaguda': (lat: 17.4601, lng: 78.3666, area: 'Kothaguda X Roads, Kondapur'),
    'jubilee hills': (lat: 17.4326, lng: 78.4071, area: 'Jubilee Hills, Hyderabad'),
    'begumpet': (lat: 17.4440, lng: 78.4622, area: 'Begumpet, Hyderabad'),
    'panjagutta': (lat: 17.4259, lng: 78.4512, area: 'Panjagutta, Hyderabad'),
    'somajiguda': (lat: 17.4250, lng: 78.4586, area: 'Somajiguda, Hyderabad'),
    'khairatabad': (lat: 17.4109, lng: 78.4615, area: 'Khairatabad, Hyderabad'),
    'lakdikapul': (lat: 17.4038, lng: 78.4614, area: 'Lakdikapul, Hyderabad'),
    'nampally': (lat: 17.3921, lng: 78.4694, area: 'Nampally Railway Station'),
    'koti': (lat: 17.3849, lng: 78.4836, area: 'Koti, Hyderabad'),
    'moosapet': (lat: 17.4694, lng: 78.4237, area: 'Moosapet Metro, Kukatpally'),
    'erragadda': (lat: 17.4547, lng: 78.4317, area: 'Erragadda, Hyderabad'),
    'sr nagar': (lat: 17.4442, lng: 78.4429, area: 'SR Nagar, Hyderabad'),
    'bachupally': (lat: 17.5474, lng: 78.3852, area: 'VNR VJIET / Bachupally'),
    'nizampet': (lat: 17.5162, lng: 78.3834, area: 'Nizampet X Roads, Hyderabad'),
    'pragathi nagar': (lat: 17.5180, lng: 78.3970, area: 'Pragathi Nagar, Kukatpally'),
    'manikonda': (lat: 17.4050, lng: 78.3870, area: 'Manikonda, Hyderabad'),
    'tolichowki': (lat: 17.3991, lng: 78.4148, area: 'Tolichowki, Hyderabad'),
    'mehdipatnam': (lat: 17.3958, lng: 78.4312, area: 'Mehdipatnam, Hyderabad'),
    'himayatnagar': (lat: 17.4017, lng: 78.4836, area: 'Himayatnagar, Hyderabad'),
    'abids': (lat: 17.3895, lng: 78.4760, area: 'Abids, Hyderabad'),
    'charminar': (lat: 17.3616, lng: 78.4747, area: 'Old City, Hyderabad'),
    'shamshabad': (lat: 17.2543, lng: 78.4071, area: 'Airport Corridor, Hyderabad'),
    'kompally': (lat: 17.5372, lng: 78.4847, area: 'Kompally, Hyderabad'),
    'alwal': (lat: 17.4995, lng: 78.5042, area: 'Alwal, Secunderabad'),
    'tarnaka': (lat: 17.4271, lng: 78.5322, area: 'Tarnaka, Hyderabad'),
    'habsiguda': (lat: 17.4167, lng: 78.5419, area: 'Habsiguda, Hyderabad'),
    'nagole': (lat: 17.3910, lng: 78.5594, area: 'Nagole Metro, Hyderabad'),
    'nanakramguda': (lat: 17.4150, lng: 78.3420, area: 'Financial District, Hyderabad'),
    'lingampally': (lat: 17.4945, lng: 78.3168, area: 'BHEL / Lingampally'),
    'uoh': (lat: 17.4567, lng: 78.3264, area: 'University of Hyderabad'),
    'bits pilani': (lat: 17.5449, lng: 78.5718, area: 'Shamirpet Campus, Hyderabad'),
  };

  /// Returns matching Hyderabad hubs for [query], ranked prefix-first like
  /// Google Maps autocomplete, including extended localities.
  static List<CampusStop> searchLocations(String query, List<CampusStop> baseStops) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return baseStops;

    final candidates = <CampusStop>[...baseStops];
    final seenNames = candidates.map((s) => s.name.toLowerCase()).toSet();

    for (final entry in _extraHyderabadLocalities.entries) {
      final displayName = _formatPlaceName(entry.key);
      if (seenNames.add(displayName.toLowerCase())) {
        candidates.add(
          _fromCoords(
            id: 'hyd_${entry.key.replaceAll(' ', '_')}',
            name: displayName,
            area: entry.value.area,
            lat: entry.value.lat,
            lng: entry.value.lng,
          ),
        );
      }
    }

    final scored = <({CampusStop stop, int score})>[];
    for (final s in candidates) {
      final name = s.name.toLowerCase();
      final area = s.area.toLowerCase();
      int? score;
      if (name == q) {
        score = 0;
      } else if (name.startsWith(q)) {
        score = 1;
      } else if (name.split(RegExp(r'[\s()/-]+')).any((w) => w.startsWith(q))) {
        score = 2;
      } else if (name.contains(q)) {
        score = 3;
      } else if (area.startsWith(q) ||
          area.split(RegExp(r'[\s()/,.-]+')).any((w) => w.startsWith(q))) {
        score = 4;
      } else if (area.contains(q)) {
        score = 5;
      }
      if (score != null) {
        scored.add((stop: s, score: score));
      }
    }

    scored.sort((a, b) {
      final cmp = a.score.compareTo(b.score);
      if (cmp != 0) return cmp;
      return b.stop.activeCommuters.compareTo(a.stop.activeCommuters);
    });

    return scored.map((e) => e.stop).toList();
  }

  static String _formatPlaceName(String key) {
    const acronyms = {'kphb', 'jntu', 'cmr', 'cmrec', 'uoh', 'bits', 'sr'};
    return key
        .split(' ')
        .where((w) => w.isNotEmpty)
        .map((w) => acronyms.contains(w) ? w.toUpperCase() : w[0].toUpperCase() + w.substring(1))
        .join(' ');
  }

  /// Resolves any typed Hyderabad locality text into a usable [CampusStop].
  static CampusStop resolveLocationInput(
    String rawText,
    List<CampusStop> baseStops,
  ) {
    final trimmed = rawText.trim();
    final q = trimmed.toLowerCase();
    if (q.isEmpty) return baseStops.first;

    for (final s in baseStops) {
      if (s.name.toLowerCase() == q || s.name.toLowerCase().contains(q)) {
        return s;
      }
    }

    for (final entry in _extraHyderabadLocalities.entries) {
      if (q.contains(entry.key) || entry.key.contains(q)) {
        return _fromCoords(
          id: 'hyd_${entry.key.replaceAll(' ', '_')}',
          name: trimmed,
          area: entry.value.area,
          lat: entry.value.lat,
          lng: entry.value.lng,
        );
      }
    }

    // Deterministic Hyderabad fallback coordinate so custom addresses still work.
    final hash = q.codeUnits.fold<int>(0, (acc, c) => (acc * 31 + c) & 0x7fffffff);
    final lat = 17.37 + ((hash % 1000) / 1000.0) * 0.14;
    final lng = 78.34 + (((hash ~/ 1000) % 1000) / 1000.0) * 0.20;
    return _fromCoords(
      id: 'hyd_custom_${hash % 100000}',
      name: trimmed,
      area: 'Hyderabad Locality',
      lat: lat,
      lng: lng,
    );
  }

  static CampusStop _fromCoords({
    required String id,
    required String name,
    required String area,
    required double lat,
    required double lng,
  }) {
    final x = ((lng - 78.30) / 0.28).clamp(0.08, 0.92);
    final y = (1.0 - ((lat - 17.33) / 0.22)).clamp(0.08, 0.92);
    return CampusStop(
      id: id,
      name: name,
      area: area,
      mapX: x,
      mapY: y,
      latitude: lat,
      longitude: lng,
      activeCommuters: 12,
    );
  }

  static StudentProfile defaultProfile() {
    return const StudentProfile(
      id: 'student_preview_01',
      fullName: 'Aarav Reddy',
      collegeEmail: 'aarav.reddy@cmrec.ac.in',
      collegeName: 'CMR Engineering College (CMREC), Kandlakoya',
      departmentYear: 'B.Tech CSE • Year 3',
      rating: 4.9,
      completedTrips: 28,
      totalPetrolSavedInr: 3420,
      co2SavedKg: 46.5,
      verifiedStudent: true,
      acPreferred: true,
      musicFriendly: true,
      quietRide: false,
      campusOnly: true,
      vehicle: VehicleInfo(
        category: VehicleCategory.car,
        model: 'Hyundai i20 Sportz',
        color: 'Graphite Grey',
        plateNumber: 'TS 09 EX 4821',
        fuelType: 'Petrol',
        totalSeats: 4,
      ),
    );
  }

  static List<RideOfferPreview> initialRideOffers() {
    final now = DateTime.now();
    final base = DateTime(now.year, now.month, now.day, now.hour, 0)
        .add(const Duration(hours: 1));

    final kukatpally = stops[0];
    final jntuh = stops[1];
    final miyapur = stops[2];
    final kondapur = stops[3];
    final hitec = stops[4];
    final gachibowli = stops[5];
    final cbit = stops[6];
    final ameerpet = stops[7];
    final banjara = stops[8];
    final secunderabad = stops[9];
    final osmania = stops[10];
    final uppal = stops[11];

    return [
      RideOfferPreview(
        id: 'ride_hyd_kukatpally_1',
        driverName: 'Bhargav Sai',
        driverCollege: 'CMREC Kandlakoya',
        driverRating: 4.9,
        driverTrips: 42,
        verifiedVehicle: true,
        vehicle: const VehicleInfo(
          category: VehicleCategory.car,
          model: 'Honda City ZX',
          color: 'Silver',
          plateNumber: 'TS 09 AB 7319',
          fuelType: 'Petrol',
          totalSeats: 4,
        ),
        pickup: kukatpally,
        destination: hitec,
        waypoints: [jntuh, kondapur],
        departureTime: base.add(const Duration(minutes: 15)),
        flexibilityMinutes: 20,
        totalSeats: 4,
        availableSeats: 3,
        maxDetourKm: 2.5,
        routeDistanceKm: 9.2,
        estimatedDurationMin: 22,
        estimatedTotalFuelInr: 165,
        perSeatContributionInr: 45,
        tags: ['Kukatpally', 'Verified Vehicle', 'Departs Soon'],
      ),
      RideOfferPreview(
        id: 'ride_hyd_bike_kukatpally_1',
        driverName: 'Deepak Reddy',
        driverCollege: 'CMREC Kandlakoya',
        driverRating: 4.9,
        driverTrips: 37,
        verifiedVehicle: true,
        vehicle: const VehicleInfo(
          category: VehicleCategory.bike,
          model: 'Royal Enfield Hunter 350',
          color: 'Dapper Grey',
          plateNumber: 'TS 07 BK 3501',
          fuelType: 'Petrol',
          totalSeats: 2,
          helmetProvided: true,
        ),
        pickup: jntuh,
        destination: gachibowli,
        waypoints: [kukatpally, kondapur, hitec],
        departureTime: base.add(const Duration(minutes: 10)),
        flexibilityMinutes: 20,
        totalSeats: 1,
        availableSeats: 1,
        maxDetourKm: 2.0,
        routeDistanceKm: 10.4,
        estimatedDurationMin: 20,
        estimatedTotalFuelInr: 46,
        perSeatContributionInr: 23,
        tags: ['Bike · Pillion', 'Helmet Provided', 'Kukatpally'],
      ),
      RideOfferPreview(
        id: 'ride_hyd_car_2',
        driverName: 'Umesh Kumar',
        driverCollege: 'CMREC Kandlakoya',
        driverRating: 4.8,
        driverTrips: 24,
        verifiedVehicle: true,
        vehicle: const VehicleInfo(
          category: VehicleCategory.car,
          model: 'Tata Nexon',
          color: 'Midnight Black',
          plateNumber: 'TS 08 CD 9120',
          fuelType: 'Petrol',
          totalSeats: 4,
        ),
        pickup: miyapur,
        destination: gachibowli,
        waypoints: [kukatpally, kondapur],
        departureTime: base.add(const Duration(minutes: 30)),
        flexibilityMinutes: 30,
        totalSeats: 4,
        availableSeats: 2,
        maxDetourKm: 2.5,
        routeDistanceKm: 11.4,
        estimatedDurationMin: 25,
        estimatedTotalFuelInr: 180,
        perSeatContributionInr: 50,
        tags: ['Verified Vehicle', 'Low Cost'],
      ),
      RideOfferPreview(
        id: 'ride_hyd_bike_2',
        driverName: 'Diya Sharma',
        driverCollege: 'CMREC Kandlakoya',
        driverRating: 5.0,
        driverTrips: 29,
        verifiedVehicle: true,
        vehicle: const VehicleInfo(
          category: VehicleCategory.bike,
          model: 'Yamaha FZ-S V4',
          color: 'Matte Emerald',
          plateNumber: 'TS 09 TW 8842',
          fuelType: 'Petrol',
          totalSeats: 2,
          helmetProvided: true,
        ),
        pickup: secunderabad,
        destination: ameerpet,
        waypoints: [osmania],
        departureTime: base.add(const Duration(minutes: 20)),
        flexibilityMinutes: 15,
        totalSeats: 1,
        availableSeats: 1,
        maxDetourKm: 1.8,
        routeDistanceKm: 7.4,
        estimatedDurationMin: 16,
        estimatedTotalFuelInr: 36,
        perSeatContributionInr: 18,
        tags: ['Bike · Pillion', 'Helmet Provided', 'Departs Soon'],
      ),
      RideOfferPreview(
        id: 'ride_hyd_car_3',
        driverName: 'Rohan Varma',
        driverCollege: 'CMREC Kandlakoya',
        driverRating: 5.0,
        driverTrips: 31,
        verifiedVehicle: true,
        vehicle: const VehicleInfo(
          category: VehicleCategory.car,
          model: 'Maruti Baleno',
          color: 'Pearl White',
          plateNumber: 'TS 07 EF 2044',
          fuelType: 'Petrol',
          totalSeats: 3,
        ),
        pickup: ameerpet,
        destination: cbit,
        waypoints: [banjara, hitec, gachibowli],
        departureTime: base.add(const Duration(minutes: 12)),
        flexibilityMinutes: 20,
        totalSeats: 3,
        availableSeats: 2,
        maxDetourKm: 2.5,
        routeDistanceKm: 15.8,
        estimatedDurationMin: 32,
        estimatedTotalFuelInr: 220,
        perSeatContributionInr: 65,
        tags: ['Departs Soon', 'Quiet Ride'],
      ),
      RideOfferPreview(
        id: 'ride_hyd_car_4',
        driverName: 'Sneha Kulkarni',
        driverCollege: 'CMREC Kandlakoya',
        driverRating: 4.7,
        driverTrips: 18,
        verifiedVehicle: true,
        vehicle: const VehicleInfo(
          category: VehicleCategory.car,
          model: 'Hyundai Venue',
          color: 'Titan Grey',
          plateNumber: 'TS 10 GH 5518',
          fuelType: 'Petrol',
          totalSeats: 4,
        ),
        pickup: uppal,
        destination: kukatpally,
        waypoints: [osmania, secunderabad, ameerpet],
        departureTime: base.add(const Duration(minutes: 25)),
        flexibilityMinutes: 25,
        totalSeats: 4,
        availableSeats: 3,
        maxDetourKm: 3.0,
        routeDistanceKm: 21.5,
        estimatedDurationMin: 42,
        estimatedTotalFuelInr: 260,
        perSeatContributionInr: 70,
        tags: ['Cross-City', 'Kukatpally'],
      ),
    ];
  }

  static List<JourneyRecord> initialJourneys(List<RideOfferPreview> offers) {
    final now = DateTime.now();
    final first = buildMatch(
      ride: offers[0],
      query: RideSearchQuery(
        pickup: stops[0],
        destination: stops[4],
        preferredDeparture: offers[0].departureTime,
        flexibilityMinutes: 20,
        passengers: 1,
      ),
    );
    final past = buildMatch(
      ride: offers[1],
      query: RideSearchQuery(
        pickup: stops[1],
        destination: stops[5],
        preferredDeparture: now.subtract(const Duration(days: 1)),
        flexibilityMinutes: 15,
        passengers: 1,
      ),
    );
    final pendingOffer = buildMatch(
      ride: offers[4],
      query: RideSearchQuery(
        pickup: stops[7],
        destination: stops[6],
        preferredDeparture: offers[4].departureTime,
        flexibilityMinutes: 15,
        passengers: 1,
      ),
    );

    return [
      JourneyRecord(
        id: 'j_upcoming_1',
        bookingCode: 'SFR-4829',
        role: JourneyRole.passenger,
        status: JourneyStatus.upcoming,
        match: first,
        createdAt: now.subtract(const Duration(minutes: 25)),
      ),
      JourneyRecord(
        id: 'j_pending_1',
        bookingCode: 'SFR-4910',
        role: JourneyRole.passenger,
        status: JourneyStatus.pending,
        match: pendingOffer,
        createdAt: now.subtract(const Duration(minutes: 10)),
      ),
      JourneyRecord(
        id: 'j_completed_1',
        bookingCode: 'SFR-4102',
        role: JourneyRole.passenger,
        status: JourneyStatus.completed,
        match: past,
        createdAt: now.subtract(const Duration(days: 1)),
      ),
    ];
  }

  /// Computes compatibility score and reasoning using real coordinates (Haversine
  /// proximity + direction vector + vehicle category rules).
  static RideMatchPreview buildMatch({
    required RideOfferPreview ride,
    required RideSearchQuery query,
  }) {
    final rideVecX = ride.destination.longitude - ride.pickup.longitude;
    final rideVecY = ride.destination.latitude - ride.pickup.latitude;
    final reqVecX = query.destination.longitude - query.pickup.longitude;
    final reqVecY = query.destination.latitude - query.pickup.latitude;

    final rideMag = math.sqrt(rideVecX * rideVecX + rideVecY * rideVecY);
    final reqMag = math.sqrt(reqVecX * reqVecX + reqVecY * reqVecY);

    double cosineSim = 0.5;
    if (rideMag > 1e-6 && reqMag > 1e-6) {
      cosineSim = (rideVecX * reqVecX + rideVecY * reqVecY) / (rideMag * reqMag);
    }
    final directionRatio = ((cosineSim + 1) / 2).clamp(0.0, 1.0);

    final pickupDistKm = SafarLocationService.haversineKm(
      ride.pickup.latitude,
      ride.pickup.longitude,
      query.pickup.latitude,
      query.pickup.longitude,
    );

    final waypointNearPickup = ride.waypoints.any(
      (w) =>
          SafarLocationService.haversineKm(
            w.latitude,
            w.longitude,
            query.pickup.latitude,
            query.pickup.longitude,
          ) <
          2.8 ||
          w.id == query.pickup.id,
    );

    final dropMatches =
        ride.destination.id == query.destination.id ||
        ride.waypoints.any((w) => w.id == query.destination.id) ||
        SafarLocationService.haversineKm(
              ride.destination.latitude,
              ride.destination.longitude,
              query.destination.latitude,
              query.destination.longitude,
            ) <
            2.2;

    final detourKm = double.parse(
      (waypointNearPickup || pickupDistKm <= 1.0
              ? 0.5
              : (pickupDistKm * 0.45).clamp(0.2, ride.maxDetourKm + 1.5))
          .toStringAsFixed(1),
    );

    final timeDeltaMin = ride.departureTime
        .difference(query.preferredDeparture)
        .inMinutes
        .abs();
    final maxWindow = math.max(
      query.flexibilityMinutes,
      ride.flexibilityMinutes,
    );
    final timeScore = timeDeltaMin <= maxWindow
        ? 1.0 - (timeDeltaMin / (maxWindow + 15)) * 0.35
        : 0.45;

    final corridorBonus =
        (waypointNearPickup || pickupDistKm <= 1.5) ? 0.14 : 0.0;
    final dropBonus = dropMatches ? 0.14 : 0.0;

    final rawScore =
        (directionRatio * 54 + timeScore * 24 + (corridorBonus + dropBonus) * 78)
            .round()
            .clamp(50, 98);

    final reasons = <String>[
      '${(directionRatio * 100).round()}% corridor heading alignment',
      if (ride.vehicle.isBike)
        ride.vehicle.helmetProvided
            ? 'Two-wheeler pillion ride • Helmet provided'
            : 'Two-wheeler pillion ride • Bring helmet',
      if (query.pickup.isCurrentGps)
        'Matched from your live GPS (${pickupDistKm.toStringAsFixed(1)} km from driver start)'
      else if (ride.pickup.id == query.pickup.id)
        'Exact pickup match at ${query.pickup.name}'
      else if (waypointNearPickup)
        'Passes near ${query.pickup.name}'
      else
        'Only $detourKm km detour along corridor',
      if (timeDeltaMin <= 15)
        'Departs within $timeDeltaMin min of your window'
      else
        'Within ±$maxWindow min flexible window',
      'Splits fuel to ₹${ride.perSeatContributionInr}/seat (${ride.availableSeats} ${ride.vehicle.isBike ? "pillion" : "seat(s)"} open)',
    ];

    final pickupTime = ride.departureTime.add(
      Duration(minutes: pickupDistKm <= 0.8 ? 0 : 6),
    );
    final arrivalTime = pickupTime.add(
      Duration(minutes: math.max(10, ride.estimatedDurationMin - 3)),
    );

    final co2Saved = double.parse(
      (ride.routeDistanceKm *
              (ride.vehicle.isBike ? 0.08 : 0.14) *
              query.passengers)
          .toStringAsFixed(1),
    );

    return RideMatchPreview(
      ride: ride,
      passengerPickup: query.pickup,
      passengerDropoff: query.destination,
      compatibilityScore: rawScore,
      estimatedCostContributionInr:
          ride.perSeatContributionInr * query.passengers,
      passengerCount: query.passengers,
      estimatedPickupTime: pickupTime,
      estimatedArrivalTime: arrivalTime,
      detourKm: detourKm,
      matchReasons: reasons,
      co2SavedKg: co2Saved,
    );
  }

  static String formatTime(DateTime dt) {
    final hour12 = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final minute = dt.minute.toString().padLeft(2, '0');
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    return '$hour12:$minute $period';
  }

  static String formatDateShort(DateTime dt) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${dt.day} ${months[dt.month - 1]}';
  }
}
