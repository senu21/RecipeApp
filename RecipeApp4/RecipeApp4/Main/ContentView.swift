//
//  ContentView.swift
//  RecipeApp4
//
//  Created by Senuri on 2025-08-19.
//

import SwiftUI

struct ContentView: View {
    @AppStorage("status") var logged = false   // check login status
    
    var body: some View {
        NavigationView {
            if logged {
                TabBar()   // show main app after login
                    .navigationBarHidden(true)
            } else {
                LoginSignupView()   // show login/signup first
                    .navigationBarHidden(true)
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .environmentObject(RecipesViewModel())
    }
}
