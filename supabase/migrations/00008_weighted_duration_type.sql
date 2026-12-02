-- =============================================================================
-- Migration 00008: Add 'weighted_duration' exercise type
-- A weighted duration-based exercise (e.g. weighted plank, weighted dead hang).
-- Records weight + duration per set; no reps.
-- =============================================================================

-- The original CHECK in 00001 only covered the first 5 types. Drop and recreate
-- to include all types that the application already uses plus the new one.
ALTER TABLE exercises
  DROP CONSTRAINT IF EXISTS exercises_exercise_type_check;

ALTER TABLE exercises
  ADD CONSTRAINT exercises_exercise_type_check
    CHECK (exercise_type IN (
      'bodyweight',
      'weighted',
      'assisted',
      'duration',
      'static_hold',
      'distance',
      'rounds',
      'calories',
      'weighted_duration'
    ));
