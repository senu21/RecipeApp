import SwiftUI

struct HomeView: View {
    @EnvironmentObject var recipesVM: RecipesViewModel

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Custom header with title and subtitle
                    VStack(alignment: .leading, spacing: 6) {
                        Text("My Recipes")
                            .font(.system(size: 34, weight: .bold, design: .rounded))
                            .foregroundColor(.blue)  // Use system blue for now

                        Text("Delicious ideas just for you")
                            .font(.subheadline)
                            .foregroundColor(Color.gray.opacity(0.7))
                    }
                    .padding(.horizontal)
                    .padding(.top, 24)

                    // Recipe list view
                    RecipeList(recipes: recipesVM.recipes)
                        .padding(.horizontal)
                }
                .padding(.bottom, 30)
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    EmptyView()  // Hide default nav bar title for custom header
                }
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
        .background(Color(.systemBackground).edgesIgnoringSafeArea(.all))  // Default background color
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
            .environmentObject(RecipesViewModel())
            .preferredColorScheme(.light)
    }
}
