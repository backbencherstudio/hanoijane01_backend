UPDATE "exhibitions"
SET "started_at" = TIMESTAMP '2027-01-08 00:00:00',
    "ended_at" = TIMESTAMP '2027-01-09 00:00:00',
    "updated_at" = CURRENT_TIMESTAMP AT TIME ZONE 'UTC'
WHERE "deleted_at" IS NULL
  AND ("slug" = 'itba-expo-next-100' OR "title" = 'ITBA EXPO The NEXT 100')
  AND "started_at" = TIMESTAMP '2027-01-06 00:00:00'
  AND (
    "ended_at" IS NULL
    OR "ended_at" IN (TIMESTAMP '2027-01-08 00:00:00', TIMESTAMP '2027-01-09 00:00:00')
  );
