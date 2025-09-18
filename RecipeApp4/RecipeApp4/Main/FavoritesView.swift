import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var recipesVM: RecipesViewModel
    
    var body: some View {
        NavigationView {
            if recipesVM.favoriteRecipes.isEmpty {
                Text("No favorites yet ❤️")
                    .font(.headline)
                    .foregroundColor(.gray)
            } else {
                List {
                    ForEach(recipesVM.favoriteRecipes) { recipe in
                        NavigationLink(destination: RecipeView(recipe: recipe)) {
                            Text(recipe.name)
                        }
                    }
                }
                .navigationTitle("Favorites")
            }
        }
        .navigationViewStyle(.stack)
    }
}

#Preview {
    FavoritesView()
        .environmentObject(RecipesViewModel())
}
