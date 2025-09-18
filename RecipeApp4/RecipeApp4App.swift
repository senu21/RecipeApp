//
//  RecipeApp4App.swift
//  RecipeApp4
//

import SwiftUI

@main
struct RecipeApp4App: App {
    @StateObject var recipesViewModel = RecipesViewModel()
    @StateObject var plannerVM = MealPlannerViewModel()

    @AppStorage("status") private var logged: Bool = false

    // 👇 Add this initializer
    init() {
        UserDefaults.standard.set(false, forKey: "status") // Always start at login for testing
        NotificationManager.instance.requestPermission()  // 👈 ask once

    }

    var body: some Scene {
        WindowGroup {
            if logged {
                ContentView()
                    .environmentObject(recipesViewModel)
                    .environmentObject(plannerVM)
            } else {
                LoginSignupView()
            }
        }
    }
}
