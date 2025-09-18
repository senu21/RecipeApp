import SwiftUI

struct MealPlannerView: View {
    @EnvironmentObject var plannerVM: MealPlannerViewModel
    @State private var selectedDay: MealPlannerWeekday?

    private let dayColors: [MealPlannerWeekday: Color] = [
        .monday: .blue,
        .tuesday: .green,
        .wednesday: .purple,
        .thursday: .orange,
        .friday: .pink,
        .saturday: .teal,
        .sunday: .red
    ]

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 25) {
                    Text("")
                        .font(.largeTitle)
                        .bold()
                        .padding(.top)
                        .foregroundStyle(
                            LinearGradient(colors: [.blue, .purple], startPoint: .leading, endPoint: .trailing)
                        )

                    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 20), count: 2), spacing: 20) {
                        ForEach(MealPlannerWeekday.allCases) { day in
                            let color = dayColors[day] ?? .gray

                            VStack(spacing: 10) {
                                Text(day.displayName)
                                    .font(.headline)
                                    .foregroundColor(.white)
                                    .padding(.vertical, 6)
                                    .frame(maxWidth: .infinity)
                                    .background(color.gradient)
                                    .cornerRadius(10)

                                if let recipe = plannerVM.weeklyPlan[day] {
                                    VStack(spacing: 6) {
                                        if !recipe.image.isEmpty, let url = URL(string: recipe.image) {
                                            AsyncImage(url: url) { img in
                                                img.resizable().scaledToFill()
                                            } placeholder: {
                                                Color.gray.opacity(0.2)
                                            }
                                            .frame(height: 80)
                                            .clipped()
                                            .cornerRadius(8)
                                        }

                                        Text(recipe.name)
                                            .font(.subheadline)
                                            .fontWeight(.semibold)
                                            .multilineTextAlignment(.center)
                                            .lineLimit(2)

                                        Button(role: .destructive) {
                                            plannerVM.removeRecipe(from: day)
                                        } label: {
                                            Label("Remove", systemImage: "trash")
                                                .font(.caption)
                                        }
                                        .padding(.top, 4)
                                    }
                                } else {
                                    Button {
                                        selectedDay = day
                                    } label: {
                                        Label("Assign Recipe", systemImage: "plus.circle.fill")
                                            .font(.subheadline)
                                            .padding(8)
                                            .frame(maxWidth: .infinity)
                                            .background(color.opacity(0.15))
                                            .cornerRadius(10)
                                    }
                                    .buttonStyle(.scale)
                                }
                            }
                            .padding()
                            .frame(maxWidth: .infinity, minHeight: 150)
                            .background(RoundedRectangle(cornerRadius: 15).fill(Color.white))
                            .shadow(color: color.opacity(0.3), radius: 6, x: 0, y: 3)
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .sheet(item: $selectedDay) { day in
                RecipePickerView(selectedDay: day)
            }
            .navigationTitle("Meal Planner")
        }
        .navigationViewStyle(.stack)
    }
}

// Button animation style
struct ScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: configuration.isPressed)
    }
}

extension ButtonStyle where Self == ScaleButtonStyle {
    static var scale: ScaleButtonStyle { ScaleButtonStyle() }
}
