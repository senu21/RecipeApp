import SwiftUI

struct RecipePickerView: View {
    @EnvironmentObject var recipesVM: RecipesViewModel
    @EnvironmentObject var plannerVM: MealPlannerViewModel
    
    var selectedDay: MealPlannerWeekday
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            List {
                ForEach(recipesVM.recipes) { recipe in
                    Button {
                        plannerVM.assign(recipe: recipe, to: selectedDay)
                        dismiss()
                    } label: {
                        Text(recipe.name)
                    }
                }
            }
            .navigationTitle("Select Recipe")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    RecipePickerView(selectedDay: .monday)
        .environmentObject(RecipesViewModel())
        .environmentObject(MealPlannerViewModel())
}
