BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "book_entry" (
    "id" bigserial PRIMARY KEY,
    "patientId" bigint NOT NULL,
    "kind" text NOT NULL,
    "name" text NOT NULL,
    "detail" text NOT NULL,
    "relationship" text,
    "familiarName" text,
    "date" text,
    "location" text,
    "items" json NOT NULL,
    "links" json NOT NULL,
    "included" boolean NOT NULL,
    "sharing" boolean NOT NULL,
    "source" text,
    "approvedBy" text NOT NULL,
    "archived" boolean NOT NULL
);

-- Indexes
CREATE INDEX "book_entry_idx" ON "book_entry" USING btree ("patientId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "care_device" (
    "id" bigserial PRIMARY KEY,
    "patientId" bigint NOT NULL,
    "digest" text NOT NULL,
    "expires" timestamp without time zone NOT NULL,
    "paired" boolean NOT NULL,
    "revoked" boolean NOT NULL,
    "lastSeen" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "care_device_idx" ON "care_device" USING btree ("digest");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "care_grant" (
    "id" bigserial PRIMARY KEY,
    "patientId" bigint NOT NULL,
    "actor" text NOT NULL,
    "role" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "care_grant_idx" ON "care_grant" USING btree ("actor", "patientId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "care_notice" (
    "id" bigserial PRIMARY KEY,
    "patientId" bigint NOT NULL,
    "kind" text NOT NULL,
    "title" text NOT NULL,
    "at" timestamp without time zone NOT NULL,
    "status" text NOT NULL
);

-- Indexes
CREATE INDEX "care_notice_idx" ON "care_notice" USING btree ("patientId", "at");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "care_photo" (
    "id" bigserial PRIMARY KEY,
    "entryId" bigint NOT NULL,
    "jpeg" bytea NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "care_photo_idx" ON "care_photo" USING btree ("entryId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "care_profile" (
    "id" bigserial PRIMARY KEY,
    "fullName" text NOT NULL,
    "preferredName" text NOT NULL,
    "language" text NOT NULL,
    "timezone" text NOT NULL,
    "version" bigint NOT NULL,
    "synthetic" boolean NOT NULL
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "care_score" (
    "id" bigserial PRIMARY KEY,
    "patientId" bigint NOT NULL,
    "roundKey" text NOT NULL,
    "game" text NOT NULL,
    "level" bigint NOT NULL,
    "language" text NOT NULL,
    "completed" boolean NOT NULL,
    "accuracy" double precision NOT NULL,
    "hints" bigint NOT NULL,
    "attempts" bigint NOT NULL,
    "durationMs" bigint NOT NULL,
    "at" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "care_score_idx" ON "care_score" USING btree ("roundKey");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "book_entry"
    ADD CONSTRAINT "book_entry_fk_0"
    FOREIGN KEY("patientId")
    REFERENCES "care_profile"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "care_device"
    ADD CONSTRAINT "care_device_fk_0"
    FOREIGN KEY("patientId")
    REFERENCES "care_profile"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "care_grant"
    ADD CONSTRAINT "care_grant_fk_0"
    FOREIGN KEY("patientId")
    REFERENCES "care_profile"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "care_notice"
    ADD CONSTRAINT "care_notice_fk_0"
    FOREIGN KEY("patientId")
    REFERENCES "care_profile"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "care_photo"
    ADD CONSTRAINT "care_photo_fk_0"
    FOREIGN KEY("entryId")
    REFERENCES "book_entry"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "care_score"
    ADD CONSTRAINT "care_score_fk_0"
    FOREIGN KEY("patientId")
    REFERENCES "care_profile"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR nivara
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('nivara', '20261219111013473', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219111013473', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
