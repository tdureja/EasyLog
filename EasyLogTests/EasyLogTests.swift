//
//  EasyLogTests.swift
//  EasyLogTests
//
//  Created by Tejvir Dureja on 12/30/25.
//

import Foundation
import Testing
@testable import EasyLog

struct AppDataStoreTests {

    /// A store with its own empty storage, so tests never touch the app's real data.
    private func makeStore() throws -> AppDataStore {
        let defaults = try #require(UserDefaults(suiteName: "EasyLogTests-\(UUID().uuidString)"))
        return AppDataStore(defaults: defaults)
    }

    @Test func firstLaunchIsEmpty() throws {
        #expect(try makeStore().load() == .empty)
    }

    @Test func savedDataLoadsBackUnchanged() throws {
        let store = try makeStore()
        let bench = ExerciseDefinition(name: "Bench Press", categories: ["Push"])
        let custom = ExerciseDefinition(name: "My Exercise")
        let workout = Workout(
            id: UUID(),
            workoutDate: Date(timeIntervalSinceReferenceDate: 788_918_400),
            category: "Push",
            exercises: [
                WorkoutExercise(definition: bench, unit: .kg, sets: [SetEntry(id: UUID(), weight: 62.5, reps: 8)])
            ]
        )
        let appData = AppData(workouts: [workout], categories: ["Push"], exerciseDefinitions: [bench, custom])

        store.save(appData)

        #expect(store.load() == .loaded(appData))
    }

    @Test(arguments: [
        "not json",
        // valid JSON, but the workouts have a shape this version doesn't know
        #"{"workouts":[{"title":"Leg day"}],"categories":[],"exerciseDefinitions":[]}"#
    ])
    func unreadableDataIsReportedAndLeftAlone(contents: String) throws {
        let store = try makeStore()
        let original = Data(contents.utf8)
        store.defaults.set(original, forKey: AppDataStore.key)

        #expect(store.load() == .unreadable)
        #expect(store.defaults.data(forKey: AppDataStore.key) == original)
    }

    /// Data exactly as the app wrote it in December 2026. If this fails after a model change,
    /// the new version can't open workouts already on the phone. Fix the model, not this test.
    @Test func dataFromExistingInstallsStillLoads() throws {
        let store = try makeStore()
        let json = """
        {"workouts":[{"id":"5B0E3C1A-7D42-4F7B-9A43-0C1D2E3F4A5B","workoutDate":788918400.5,"category":"Push",
        "exercises":[{"id":"6C1F4D2B-8E53-4A8C-8B54-1D2E3F4A5B6C","unit":"lbs",
        "definition":{"id":"7D2A5E3C-9F64-4B9D-9C65-2E3F4A5B6C7D","name":"Bench Press","categories":["Push"]},
        "sets":[{"id":"8E3B6F4D-A075-4CAE-8D76-3F4A5B6C7D8E","weight":135,"reps":8}]}]}],
        "categories":["Push"],
        "exerciseDefinitions":[{"id":"7D2A5E3C-9F64-4B9D-9C65-2E3F4A5B6C7D","name":"Bench Press","categories":["Push"]}]}
        """
        store.defaults.set(Data(json.utf8), forKey: AppDataStore.key)

        guard case .loaded(let appData) = store.load() else {
            Issue.record("Existing data could not be read")
            return
        }
        let exercise = try #require(appData.workouts.first?.exercises.first)
        #expect(exercise.definition.name == "Bench Press")
        #expect(exercise.sets.first?.weight == 135)
        #expect(exercise.sets.first?.reps == 8)
    }
}
