import SwiftUI

struct TabBar: View {
    @StateObject var recipesVM = RecipesViewModel()
    @StateObject var plannerVM = MealPlannerViewModel()
    
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house")
                }
            
            CategoriesView()
                .tabItem {
                    Label("Categories", systemImage: "square.fill.text.grid.1x2")
                }
            
            AddRecipeView()
                .tabItem {
                    Label("New", systemImage: "plus")
                }
            
            FavoritesView()
                .tabItem {
                    Label("Favorites", systemImage: "heart")
                }
            
            MealPlannerView()
                .tabItem {
                    Label("Planner", systemImage: "calendar")
                }
            
            CalendarView()  // Your calendar view tab
                .tabItem {
                    Label("Calendar", systemImage: "calendar.circle")
                }
            
            GroceryMapView()  // Optional map view tab
                .tabItem {
                    Label("Map", systemImage: "map")
                }
            
            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gear")
                }
        }
        .environmentObject(recipesVM)
        .environmentObject(plannerVM)
    }
}
