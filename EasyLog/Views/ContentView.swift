//
//  ContentView.swift
//  EasyLog
//
//  Created by Tejvir Dureja on 12/19/25.
//

import SwiftUI
import UIKit
import Foundation

struct ContentView: View {
    @State var savedWorkouts: [Workout] = []
    @State var savedCategories: [String] = []
    @State var savedExerciseDefinitions: [ExerciseDefinition] = []
    @State private var isDataUnreadable = false

    private let store = AppDataStore()
    
    init(){
        
        let appearance = UITabBarAppearance()
        
        appearance.configureWithOpaqueBackground()
        
        appearance.backgroundColor = UIColor(
                red: 60/255,
                green: 60/255,
                blue: 65/255,
                alpha: 1
            )
        
        appearance.stackedLayoutAppearance.normal.titleTextAttributes = [
            .font: UIFont.systemFont(ofSize: 16)
        ]
        
        appearance.stackedLayoutAppearance.selected.titleTextAttributes = [
            .font: UIFont.boldSystemFont(ofSize: 18)
        ]
        
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
        
        UITabBar.appearance().tintColor = UIColor.white
        UITabBar.appearance().unselectedItemTintColor = UIColor.lightGray

        
        switch store.load() {
        case .loaded(let decoded):
            _savedWorkouts = State(initialValue: decoded.workouts)
            _savedCategories = State(initialValue: decoded.categories)
            _savedExerciseDefinitions = State(initialValue: decoded.exerciseDefinitions)

        case .unreadable:
            // leave the saved data alone: no presets and no saving
            _isDataUnreadable = State(initialValue: true)

        case .empty:
            let categoryPresets = ["Push", "Pull", "Legs", "Cardio", "Full Body", "Chest and Back", "Back and Biceps", "Core"]

            let exercisePresets: [ExerciseDefinition] = [
                ExerciseDefinition(name: "Bench Press", categories: ["Push", "Full Body", "Chest and Back"]),
                ExerciseDefinition(name: "Incline Dumbbell Press", categories: ["Push", "Full Body", "Chest and Back"]),
                ExerciseDefinition(name: "Shoulder Press", categories: ["Push", "Full Body"]),
                ExerciseDefinition(name: "Lateral Raise", categories: ["Push", "Full Body"]),
                ExerciseDefinition(name: "Tricep Pushdown", categories: ["Push", "Full Body"]),
                ExerciseDefinition(name: "Pull-Ups", categories: ["Pull", "Back and Biceps", "Full Body", "Chest and Back"]),
                ExerciseDefinition(name: "Lat Pulldown", categories: ["Pull", "Back and Biceps", "Full Body", "Chest and Back"]),
                ExerciseDefinition(name: "Barbell Back Row", categories: ["Pull", "Back and Biceps", "Full Body", "Chest and Back"]),
                ExerciseDefinition(name: "Seated Cable Row", categories: ["Pull", "Back and Biceps", "Full Body", "Chest and Back"]),
                ExerciseDefinition(name: "Face Pull", categories: ["Pull", "Back and Biceps", "Full Body", "Chest and Back"]),
                ExerciseDefinition(name: "Bicep Curl", categories: ["Pull", "Back and Biceps", "Full Body"]),
                ExerciseDefinition(name: "Rear Delt Cable fly", categories: ["Pull", "Back and Biceps", "Full Body"]),
                ExerciseDefinition(name: "Rear Delt Machine fly", categories: ["Pull", "Back and Biceps", "Full Body"]),
                ExerciseDefinition(name: "Barbell Back Squat", categories: ["Legs", "Full Body"]),
                ExerciseDefinition(name: "Romanian Deadlift", categories: ["Legs", "Full Body"]),
                ExerciseDefinition(name: "Leg Press", categories: ["Legs", "Full Body"]),
                ExerciseDefinition(name: "Hamstring Curl", categories: ["Legs", "Full Body"]),
                ExerciseDefinition(name: "Calf Raise", categories: ["Legs", "Full Body"]),
                ExerciseDefinition(name: "Plank", categories: ["Core", "Full Body"]),
                ExerciseDefinition(name: "Hanging Leg Raise", categories: ["Core", "Full Body"]),
                ExerciseDefinition(name: "Cable Crunch", categories: ["Core", "Full Body"]),
            ]
            
            _savedWorkouts = State(initialValue: [])
            _savedCategories = State(initialValue: categoryPresets)
            _savedExerciseDefinitions = State(initialValue: exercisePresets)
            
            saveAppData()
        }
        
    }
    
    func saveAppData(){
        let appData = AppData(
            workouts: savedWorkouts,
            categories: savedCategories,
            exerciseDefinitions: savedExerciseDefinitions
        )
        
        store.save(appData)
    }
    

    var body: some View {
        if isDataUnreadable {
            UnreadableDataView()
        } else {
            tabs
        }
    }

    private var tabs: some View {
        TabView{
            WorkoutView(savedWorkouts: $savedWorkouts, savedCategories: $savedCategories, savedExerciseDefinitions: $savedExerciseDefinitions)
                .tabItem{
                    Text("Workout")
                }
            CalendarView(savedWorkouts: $savedWorkouts)
                .tabItem{
                    Text("Calendar")
                }
            MotivationView()
                .tabItem{
                    Text("Motivation")
                }
        }
        .tint(Theme.accent)
        .onChange(of: savedWorkouts) {
            saveAppData()
        }
        .onChange(of: savedCategories){
            saveAppData()
        }
        .onChange(of: savedExerciseDefinitions){
            saveAppData()
        }
    }
}

func formatDate(_ date: Date) -> String {
    let formatter = DateFormatter()
    formatter.dateStyle = .medium
    formatter.timeStyle = .none
    return formatter.string(from: date)
}




#Preview {
    ContentView()
}
