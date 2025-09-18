import SwiftUI

struct CalendarView: View {
    @EnvironmentObject var plannerVM: MealPlannerViewModel
    @State private var selectedDate = Date()

    var body: some View {
        NavigationView {
            VStack {
                Text("")
                    .font(.largeTitle).bold()
                    .padding(.top)

                DatePicker("Select a date", selection: $selectedDate, displayedComponents: [.date])
                    .datePickerStyle(.graphical)
                    .padding()

                Divider()

                if let recipe = recipeForDate(selectedDate) {
                    VStack(spacing: 12) {
                        Text("Planned Meal")
                            .font(.headline)

                        if !recipe.image.isEmpty, let url = URL(string: recipe.image) {
                            AsyncImage(url: url) { img in
                                img.resizable().scaledToFit()
                            } placeholder: {
                                Color.gray.opacity(0.2)
                            }
                            .frame(height: 50)
                            .cornerRadius(10)
                        }

                        Text(recipe.name)
                            .font(.title2)
                            .multilineTextAlignment(.center)
                            .padding()
                    }
                    .padding()
                    .background(Color(.systemGroupedBackground))
                    .cornerRadius(12)
                    .shadow(radius: 3)
                } else {
                    Text("No meal planned for this day.")
                        .foregroundColor(.secondary)
                        .padding()
                }

                Spacer()
            }
            .padding()
            .navigationTitle("Calendar")
        }
        .navigationViewStyle(.stack)
    }

    func recipeForDate(_ date: Date) -> Recipe? {
        let weekdayInt = Calendar.current.component(.weekday, from: date)
        guard let weekday = weekdayFromInt(weekdayInt) else { return nil }
        return plannerVM.weeklyPlan[weekday]
    }
    
    func weekdayFromInt(_ weekdayInt: Int) -> MealPlannerWeekday? {
        switch weekdayInt {
        case 2: return .monday
        case 3: return .tuesday
        case 4: return .wednesday
        case 5: return .thursday
        case 6: return .friday
        case 7: return .saturday
        case 1: return .sunday
        default: return nil
        }
    }
}
