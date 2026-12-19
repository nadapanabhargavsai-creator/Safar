#!/usr/bin/env python3
"""SAFAR corridor analytics & Serverpod health utility (stdlib-only Python 3).

Provides deterministic Hyderabad/CMREC campus carpooling metrics matching
`safar_server/lib/src/services/routing_provider.dart` (1.28x road circuity):
  - Haversine proximity & estimated road distance between campus hubs
  - Fair petrol cost-split comparison for Car vs. Bike / Two-Wheeler rides
  - Estimated CO2 savings per shared commute
  - Optional live HTTP health probe against local or Serverpod Cloud `/health`

Examples:
    python scripts/safar_analytics.py
    python scripts/safar_analytics.py --health https://safar-hyd.serverpod.space/health
    python scripts/safar_analytics.py --json
"""

from __future__ import annotations

import argparse
import json
import math
import time
import urllib.error
import urllib.request
from dataclasses import asdict, dataclass

EARTH_RADIUS_KM = 6371.0
ROAD_CIRCUITY_FACTOR = 1.28
AVERAGE_SPEED_KMH = 27.0

# Approximate fuel economy & emission factors matching campus demo estimates.
PETROL_PRICE_INR_PER_L = 107.4
CAR_KM_PER_L = 15.0
BIKE_KM_PER_L = 42.0
CAR_CO2_KG_PER_KM = 0.14
BIKE_CO2_KG_PER_KM = 0.08

HUBS: dict[str, tuple[float, float]] = {
    "Kukatpally (KPHB)": (17.4948, 78.3996),
    "CMREC Kandlakoya": (17.6048, 78.4867),
    "Miyapur Metro Hub": (17.4968, 78.3614),
    "Kompally": (17.5372, 78.4847),
    "HITEC City (Madhapur)": (17.4435, 78.3772),
    "Gachibowli (IIIT-H)": (17.4401, 78.3489),
    "Ameerpet Metro": (17.4375, 78.4483),
    "Secunderabad Junction": (17.4399, 78.4983),
}

DEFAULT_CORRIDORS: list[tuple[str, str, str, int]] = [
    ("Kukatpally (KPHB)", "CMREC Kandlakoya", "car", 3),
    ("Kukatpally (KPHB)", "HITEC City (Madhapur)", "car", 3),
    ("Kukatpally (KPHB)", "HITEC City (Madhapur)", "bike", 1),
    ("Miyapur Metro Hub", "CMREC Kandlakoya", "bike", 1),
    ("Kompally", "CMREC Kandlakoya", "car", 3),
    ("Ameerpet Metro", "Gachibowli (IIIT-H)", "bike", 1),
]


@dataclass(frozen=True)
class CorridorReport:
    origin: str
    destination: str
    mode: str
    shared_passengers: int
    haversine_km: float
    estimated_road_km: float
    estimated_duration_min: int
    total_fuel_inr: float
    per_person_inr: float
    co2_saved_kg: float


def haversine_km(lat1: float, lng1: float, lat2: float, lng2: float) -> float:
    d_lat = math.radians(lat2 - lat1)
    d_lng = math.radians(lng2 - lng1)
    r_lat1 = math.radians(lat1)
    r_lat2 = math.radians(lat2)
    a = (
        math.sin(d_lat / 2) ** 2
        + math.cos(r_lat1) * math.cos(r_lat2) * math.sin(d_lng / 2) ** 2
    )
    return EARTH_RADIUS_KM * 2 * math.atan2(math.sqrt(a), math.sqrt(max(0.0, 1.0 - a)))


def analyze_corridor(
    origin: str,
    destination: str,
    mode: str,
    shared_passengers: int,
) -> CorridorReport:
    lat1, lng1 = HUBS[origin]
    lat2, lng2 = HUBS[destination]
    straight_km = haversine_km(lat1, lng1, lat2, lng2)
    road_km = max(0.4, straight_km * ROAD_CIRCUITY_FACTOR)
    duration_min = max(2, round((road_km / AVERAGE_SPEED_KMH) * 60) + 1)

    is_bike = mode.lower() == "bike"
    km_per_l = BIKE_KM_PER_L if is_bike else CAR_KM_PER_L
    co2_factor = BIKE_CO2_KG_PER_KM if is_bike else CAR_CO2_KG_PER_KM
    total_fuel_inr = (road_km / km_per_l) * PETROL_PRICE_INR_PER_L
    occupants = 1 + max(1, shared_passengers)
    per_person_inr = total_fuel_inr / occupants
    co2_saved_kg = road_km * co2_factor * max(1, shared_passengers)

    return CorridorReport(
        origin=origin,
        destination=destination,
        mode="Bike" if is_bike else "Car",
        shared_passengers=shared_passengers,
        haversine_km=round(straight_km, 2),
        estimated_road_km=round(road_km, 2),
        estimated_duration_min=duration_min,
        total_fuel_inr=round(total_fuel_inr, 2),
        per_person_inr=round(per_person_inr, 2),
        co2_saved_kg=round(co2_saved_kg, 2),
    )


def check_health(url: str, timeout_s: float = 10.0) -> dict[str, object]:
    start = time.perf_counter()
    req = urllib.request.Request(url, headers={"User-Agent": "safar-analytics/1.0"})
    try:
        with urllib.request.urlopen(req, timeout=timeout_s) as resp:
            latency_ms = round((time.perf_counter() - start) * 1000, 1)
            raw = resp.read().decode("utf-8", errors="replace")
            try:
                body: object = json.loads(raw)
            except json.JSONDecodeError:
                body = raw.strip()[:200]
            return {
                "url": url,
                "ok": 200 <= resp.status < 300,
                "status_code": resp.status,
                "latency_ms": latency_ms,
                "body": body,
            }
    except (urllib.error.URLError, TimeoutError, OSError) as exc:
        latency_ms = round((time.perf_counter() - start) * 1000, 1)
        return {
            "url": url,
            "ok": False,
            "latency_ms": latency_ms,
            "error": str(exc),
        }


def print_table(reports: list[CorridorReport], health: dict[str, object] | None) -> None:
    print("SAFAR Corridor Fuel-Split & CO2 Analytics (1.28x road circuity)")
    print("-" * 92)
    print(
        f"{'Corridor':42} {'Mode':5} {'Road':8} {'ETA':7} {'Fuel/Seat':11} {'CO2 Saved':9}"
    )
    print("-" * 92)
    total_co2 = 0.0
    for r in reports:
        total_co2 += r.co2_saved_kg
        corridor = f"{r.origin} -> {r.destination}"
        print(
            f"{corridor:42} {r.mode:5} "
            f"{r.estimated_road_km:>5.1f} km "
            f"{r.estimated_duration_min:>3d} min "
            f"INR {r.per_person_inr:>6.2f} "
            f"{r.co2_saved_kg:>5.2f} kg"
        )
    print("-" * 92)
    print(f"Total CO2 saved per round of shared demo rides: {total_co2:.2f} kg")

    if health is not None:
        print()
        state = "OK" if health["ok"] else "FAILED"
        print(f"Health probe [{state}]: {health['url']} ({health['latency_ms']} ms)")
        if "status_code" in health:
            print(f"  HTTP {health['status_code']} | {health['body']}")
        if "error" in health:
            print(f"  Error: {health['error']}")


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Analyze SAFAR Hyderabad/CMREC corridors and probe backend health."
    )
    parser.add_argument(
        "--health",
        metavar="URL",
        help="Optional health endpoint URL (e.g. https://safar-hyd.serverpod.space/health).",
    )
    parser.add_argument(
        "--json",
        action="store_true",
        help="Emit machine-readable JSON output.",
    )
    args = parser.parse_args()

    reports = [
        analyze_corridor(origin, dest, mode, pax)
        for origin, dest, mode, pax in DEFAULT_CORRIDORS
    ]
    health = check_health(args.health) if args.health else None

    if args.json:
        payload = {
            "corridors": [asdict(r) for r in reports],
            "total_co2_saved_kg": round(sum(r.co2_saved_kg for r in reports), 2),
        }
        if health is not None:
            payload["health"] = health
        print(json.dumps(payload, indent=2))
    else:
        print_table(reports, health)

    if health is not None and not health["ok"]:
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
