//
//  AppDataStore.swift
//  EasyLog
//

import Foundation

/// Reads and writes everything the app keeps on the phone.
struct AppDataStore {

    enum LoadResult: Equatable {
        /// Nothing has been saved yet (first launch).
        case empty
        case loaded(AppData)
        /// Something is saved, but this version of the app can't read it.
        /// Callers must not save over it, or the workout history is lost.
        case unreadable
    }

    static let key = "AppData"

    var defaults: UserDefaults = .standard

    func load() -> LoadResult {
        guard let saved = defaults.object(forKey: Self.key) else {
            return .empty
        }

        guard let data = saved as? Data,
              let appData = try? JSONDecoder().decode(AppData.self, from: data) else {
            return .unreadable
        }

        return .loaded(appData)
    }

    func save(_ appData: AppData) {
        if let encoded = try? JSONEncoder().encode(appData) {
            defaults.set(encoded, forKey: Self.key)
        }
    }
}
