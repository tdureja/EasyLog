# EasyLog Devlog

A running log of development sessions and next steps.

## Next Steps

- [ ] Wire the backend endpoints to the Swift app (`APIService.swift`)
- [ ] Hook up `ContentView` to load/save workouts through the API
- [ ] Connect exercise instances and sets to the backend

## Open Items

- [ ] **Broken build (definitionId change):** `ExerciseInstance` now stores `definitionId` instead of `definition`. Still need to fix the name lookup (`Text(exercise.definition.name)`) in `WorkoutView.swift:48` and `PastWorkoutView.swift:20`. They may need `savedExerciseDefinitions` passed in.
- [ ] **Embedded definitions:** `WorkoutExercise` stores a full copy of `ExerciseDefinition` instead of referencing it by id. Revisit when wiring to the backend.
- [ ] **Unit mismatch:** Swift `WeightUnit` is `lbs`/`kg`, the backend enum is `LBS`/`KG`. Needs mapping or matching raw values before the app can talk to the API.
- [ ] **Ordering:** double check that exercise instances and sets come back in a stable order (no `@OrderColumn` or order index on the backend).

### To look at next session (not required fixes)

- [ ] **Save trigger:** `ContentView` only calls `saveAppData()` when `savedWorkouts` or `savedCategories` change, not `savedExerciseDefinitions`. A custom exercise is lost if the app closes before another save.
- [ ] **Workout delete:** deleting a workout that has exercise instances will likely hit a foreign key error, since `Workout` has no cascade to its `ExerciseInstance`s. Delete is untested.
- [ ] **Silent PUT:** `PUT /workouts/{id}` returns 200 and does nothing for an unknown id, unlike the other endpoints, which return 404.

## Sessions

### 2026-10-29

**Focus:** Dug further into the code, analyzed open items, and brainstormed next steps. Mostly review, no feature work.

**Done**
- Created this devlog.
- Removed the dead `[Workout]` decode block in `ContentView`'s init.
- Added a root `.gitignore`.

**Context (from recent commits)**
- Backend endpoints and DB relations implemented.
- Added `ExerciseInstance` and `Set` entities, repositories, and controllers; introduced `WeightUnit` enum.
- Full CRUD for the `Workout` entity with basic error handling.

**Next**
- Wire the backend to Swift.
