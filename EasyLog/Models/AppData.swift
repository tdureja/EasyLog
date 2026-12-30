//
//  AppData.swift
//  EasyLog
//
//  Created by Tejvir Dureja on 1/27/26.
//

import Foundation

struct AppData: Codable, Equatable {
    var workouts: [Workout]
    var categories: [String]
    var exerciseDefinitions: [ExerciseDefinition]
}
