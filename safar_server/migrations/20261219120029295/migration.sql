BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "passenger_request" (
    "id" bigserial PRIMARY KEY,
    "passengerId" bigint NOT NULL,
    "pickupLocation" text NOT NULL,
    "destination" text NOT NULL,
    "pickupLat" double precision,
    "pickupLng" double precision,
    "destinationLat" double precision,
    "destinationLng" double precision,
    "departureTime" timestamp without time zone NOT NULL,
    "flexibleMinutes" bigint NOT NULL,
    "passengerCount" bigint NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "passenger_req_passenger_idx" ON "passenger_request" USING btree ("passengerId");
CREATE INDEX "passenger_req_status_time_idx" ON "passenger_request" USING btree ("status", "departureTime");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "recurring_schedule" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "vehicleId" bigint,
    "role" text NOT NULL,
    "pickupLocation" text NOT NULL,
    "destination" text NOT NULL,
    "daysOfWeek" json NOT NULL,
    "departureMinutesFromMidnight" bigint NOT NULL,
    "flexibleMinutes" bigint NOT NULL,
    "seatsOrPassengers" bigint NOT NULL,
    "isActive" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "recurring_schedule_user_idx" ON "recurring_schedule" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ride" (
    "id" bigserial PRIMARY KEY,
    "driverId" bigint NOT NULL,
    "vehicleId" bigint NOT NULL,
    "pickupLocation" text NOT NULL,
    "destination" text NOT NULL,
    "pickupLat" double precision,
    "pickupLng" double precision,
    "destinationLat" double precision,
    "destinationLng" double precision,
    "departureTime" timestamp without time zone NOT NULL,
    "flexibleMinutes" bigint NOT NULL,
    "availableSeats" bigint NOT NULL,
    "maximumDetourKm" double precision NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "ride_driver_idx" ON "ride" USING btree ("driverId");
CREATE INDEX "ride_status_departure_idx" ON "ride" USING btree ("status", "departureTime");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ride_match" (
    "id" bigserial PRIMARY KEY,
    "rideId" bigint NOT NULL,
    "passengerRequestId" bigint,
    "passengerIds" json NOT NULL,
    "optimizedStops" json NOT NULL,
    "estimatedDistance" double precision NOT NULL,
    "estimatedDuration" bigint NOT NULL,
    "estimatedCost" double precision NOT NULL,
    "compatibilityScore" double precision NOT NULL,
    "status" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "ride_match_ride_status_idx" ON "ride_match" USING btree ("rideId", "status");
CREATE INDEX "ride_match_request_idx" ON "ride_match" USING btree ("passengerRequestId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ride_stop" (
    "id" bigserial PRIMARY KEY,
    "rideId" bigint NOT NULL,
    "passengerId" bigint,
    "location" text NOT NULL,
    "stopType" text NOT NULL,
    "stopSequence" bigint NOT NULL
);

-- Indexes
CREATE INDEX "ride_stop_ride_seq_idx" ON "ride_stop" USING btree ("rideId", "stopSequence");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "safar_user" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "email" text NOT NULL,
    "college" text NOT NULL,
    "profileImage" text,
    "verificationStatus" text NOT NULL,
    "rating" double precision NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "safar_user_email_idx" ON "safar_user" USING btree ("email");
CREATE INDEX "safar_user_college_idx" ON "safar_user" USING btree ("college");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_credential" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "passwordHash" text NOT NULL,
    "salt" text NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "user_credential_user_idx" ON "user_credential" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_session" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "tokenHash" text NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "user_session_token_idx" ON "user_session" USING btree ("tokenHash");
CREATE INDEX "user_session_user_idx" ON "user_session" USING btree ("userId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "vehicle" (
    "id" bigserial PRIMARY KEY,
    "ownerId" bigint NOT NULL,
    "vehicleType" text NOT NULL,
    "vehicleModel" text NOT NULL,
    "registrationNumber" text NOT NULL,
    "totalSeats" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "vehicle_owner_idx" ON "vehicle" USING btree ("ownerId");
CREATE UNIQUE INDEX "vehicle_reg_idx" ON "vehicle" USING btree ("registrationNumber");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "passenger_request"
    ADD CONSTRAINT "passenger_request_fk_0"
    FOREIGN KEY("passengerId")
    REFERENCES "safar_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "recurring_schedule"
    ADD CONSTRAINT "recurring_schedule_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "safar_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "recurring_schedule"
    ADD CONSTRAINT "recurring_schedule_fk_1"
    FOREIGN KEY("vehicleId")
    REFERENCES "vehicle"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "ride"
    ADD CONSTRAINT "ride_fk_0"
    FOREIGN KEY("driverId")
    REFERENCES "safar_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ride"
    ADD CONSTRAINT "ride_fk_1"
    FOREIGN KEY("vehicleId")
    REFERENCES "vehicle"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "ride_match"
    ADD CONSTRAINT "ride_match_fk_0"
    FOREIGN KEY("rideId")
    REFERENCES "ride"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ride_match"
    ADD CONSTRAINT "ride_match_fk_1"
    FOREIGN KEY("passengerRequestId")
    REFERENCES "passenger_request"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "ride_stop"
    ADD CONSTRAINT "ride_stop_fk_0"
    FOREIGN KEY("rideId")
    REFERENCES "ride"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ride_stop"
    ADD CONSTRAINT "ride_stop_fk_1"
    FOREIGN KEY("passengerId")
    REFERENCES "safar_user"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user_credential"
    ADD CONSTRAINT "user_credential_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "safar_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user_session"
    ADD CONSTRAINT "user_session_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "safar_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "vehicle"
    ADD CONSTRAINT "vehicle_fk_0"
    FOREIGN KEY("ownerId")
    REFERENCES "safar_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR safar
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('safar', '20261219120029295', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219120029295', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
