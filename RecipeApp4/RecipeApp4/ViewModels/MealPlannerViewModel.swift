import Foundation

enum MealPlannerWeekday: String, CaseIterable, Identifiable {
    case monday, tuesday, wednesday, thursday, friday, saturday, sunday
    
    var id: String { rawValue.capitalized }
    
    var displayName: String {
        rawValue.capitalized
    }
}

class MealPlannerViewModel: ObservableObject {
    @Published var weeklyPlan: [MealPlannerWeekday: Recipe] = [:]
    
    func assign(recipe: Recipe, to day: MealPlannerWeekday) {
        weeklyPlan[day] = recipe
    }
    
    func removeRecipe(from day: MealPlannerWeekday) {
        weeklyPlan.removeValue(forKey: day)
    }
}
