-- schema.sql
-- Schema Design Assignment
--
-- Scenario chosen: E. Fitness Tracker
--
-- Instructions:
--   1. Write \c to connect to your database.
--   2. Write DROP TABLE IF EXISTS statements in reverse dependency order.
--   3. Write CREATE TABLE statements in dependency order (parent tables first).
--      Use REFERENCES other_table(other_table_id) for every foreign key.
--      Use UNIQUE (col1, col2) on your association table's two foreign key columns.
--   4. Seed each table with at least 3 rows of realistic data.
--   5. Run: psql -f schema.sql  (Mac) or  sudo -u postgres psql -f schema.sql  (WSL)
--      Run it a second time to confirm it runs cleanly.
-- ============================================================
-- Step 1: Connect to your database
-- ============================================================
\ c fitness_db -- ============================================================
-- Step 2: Drop tables in reverse dependency order
-- (most dependent first, so foreign key constraints aren't violated)
-- ============================================================
DROP TABLE IF EXISTS workout_exercises;
DROP TABLE IF EXISTS workouts;
DROP TABLE IF EXISTS exercises;
DROP TABLE IF EXISTS users;
-- ============================================================
-- Step 3: Create tables in dependency order
-- (parent tables first, then tables that reference them)
-- ============================================================
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    joined_at DATE NOT NULL DEFAULT CURRENT_DATE
);
CREATE TABLE exercises (
    exercise_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    muscle_group VARCHAR(50) NOT NULL,
    equipment VARCHAR(50)
);
-- One-to-many: one user -> many workouts
CREATE TABLE workouts (
    workout_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES users(user_id),
    workout_date DATE NOT NULL DEFAULT CURRENT_DATE,
    notes TEXT
);
-- Many-to-many: workouts <-> exercises
CREATE TABLE workout_exercises (
    workout_exercise_id SERIAL PRIMARY KEY,
    workout_id INT NOT NULL REFERENCES workouts(workout_id),
    exercise_id INT NOT NULL REFERENCES exercises(exercise_id),
    sets INT,
    reps INT,
    weight_lbs NUMERIC(6, 2),
    UNIQUE (workout_id, exercise_id)
);
-- ============================================================
-- Step 4: Seed each table with at least 3 rows
-- ============================================================
INSERT INTO users (username, email, joined_at)
VALUES (
        'ibrahim_lifts',
        'ibrahim@example.com',
        '2024-01-15'
    ),
    (
        'sara_strong',
        'sara@example.com',
        '2024-03-02'
    ),
    (
        'mike_gains',
        'mike@example.com',
        '2024-06-10'
    );
INSERT INTO exercises (name, muscle_group, equipment)
VALUES ('Bench Press', 'Chest', 'Barbell'),
    ('Incline Press', 'Chest', 'Barbell'),
    ('Overhead Press', 'Shoulders', 'Barbell'),
    ('Lateral Raise', 'Shoulders', 'Dumbbells'),
    ('Preacher Curl', 'Biceps', 'EZ Bar'),
    ('Hammer Curl', 'Biceps', 'Dumbbells'),
    ('Cable Curl', 'Biceps', 'Cable Machine'),
    ('Squat', 'Legs', 'Barbell'),
    ('Romanian Deadlift', 'Legs', 'Barbell'),
    ('Lat Pulldown', 'Back', 'Cable Machine');
INSERT INTO workouts (user_id, workout_date, notes)
VALUES (
        1,
        '2025-04-06',
        'Sunday chest/shoulders/biceps session'
    ),
    (1, '2025-04-07', 'Monday legs and abs'),
    (2, '2025-04-06', 'Upper body day'),
    (3, '2025-04-05', 'Full body Saturday'),
    (
        2,
        '2025-04-04',
        'Leg day, pushed the squats heavy'
    ),
    (3, '2025-04-07', 'Back and arms focus');
INSERT INTO workout_exercises (workout_id, exercise_id, sets, reps, weight_lbs)
VALUES -- Ibrahim: Sunday (workout 1) — chest/shoulders/biceps
    (1, 1, 3, 10, 185.00),
    -- Bench Press
    (1, 3, 3, 10, 115.00),
    -- Overhead Press
    (1, 4, 3, 10, 25.00),
    -- Lateral Raise
    (1, 5, 3, 10, 65.00),
    -- Preacher Curl
    (1, 6, 3, 10, 35.00),
    -- Hammer Curl
    -- Ibrahim: Monday (workout 2) — legs
    (2, 8, 4, 8, 225.00),
    -- Squat
    (2, 9, 3, 10, 135.00),
    -- Romanian Deadlift
    -- Sara: Sunday (workout 3) — upper body
    (3, 2, 3, 10, 105.00),
    -- Incline Press
    (3, 3, 3, 10, 85.00),
    -- Overhead Press
    (3, 7, 3, 12, 40.00),
    -- Cable Curl
    -- Mike: Saturday (workout 4) — full body
    (4, 1, 3, 8, 155.00),
    -- Bench Press
    (4, 8, 3, 8, 185.00),
    -- Squat
    (4, 10, 3, 12, 90.00),
    -- Lat Pulldown
    -- Sara: Leg day (workout 5)
    (5, 8, 4, 6, 175.00),
    -- Squat
    (5, 9, 3, 10, 115.00),
    -- Romanian Deadlift
    -- Mike: Back/arms (workout 6)
    (6, 10, 4, 10, 110.00),
    -- Lat Pulldown
    (6, 6, 3, 12, 40.00),
    -- Hammer Curl
    (6, 7, 3, 12, 45.00);
-- Cable Curl