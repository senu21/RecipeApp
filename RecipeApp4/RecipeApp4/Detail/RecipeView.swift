//
//  RecipeView.swift
//  RecipeApp4
//

import SwiftUI

struct RecipeView: View {
    let recipe: Recipe                          // passed in
    @EnvironmentObject var recipesVM: RecipesViewModel   //  FIX: provide env object
    @Environment(\.dismiss) private var dismiss

    // Always show the latest version from the VM (reflects favorite state, etc.)
    private var displayRecipe: Recipe {
        recipesVM.recipe(withId: recipe.id) ?? recipe
    }

    var body: some View {
        ScrollView {
            AsyncImage(url: URL(string: displayRecipe.image)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } placeholder: {
                Image(systemName: "photo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100, alignment: .center)
                    .foregroundColor(.white.opacity(0.7))
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
            .frame(height: 200)
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [Color(.gray).opacity(0.3), Color(.gray)]),
                    startPoint: .top,
                    endPoint: .bottom
                )
            )

            VStack(spacing: 30) {
                Text(displayRecipe.name)
                    .font(.largeTitle)
                    .bold()
                    .multilineTextAlignment(.center)

                VStack(alignment: .leading, spacing: 30) {
                    if !displayRecipe.description.isEmpty {
                        Text(displayRecipe.description)
                    }

                    if !displayRecipe.ingredients.isEmpty {
                        VStack(alignment: .leading, spacing: 20) {
                            Text("Ingredients").font(.headline)
                            Text(displayRecipe.ingredients)
                        }
                    }

                    if !displayRecipe.directions.isEmpty {
                        VStack(alignment: .leading, spacing: 20) {
                            Text("Directions").font(.headline)
                            Text(displayRecipe.directions)
                        }
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(.horizontal)
        }
        .ignoresSafeArea(.container, edges: .top)
        .navigationBarBackButtonHidden(true)   // ✅ Hide system back button
        .toolbar {
            // ✅ Custom Back Button
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: { dismiss() }) {
                    Label("Back", systemImage: "chevron.left")
                }
            }

            // Favorite Button
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    recipesVM.toggleFavorite(id: recipe.id)
                } label: {
                    Image(systemName: recipesVM.isFavorite(id: recipe.id) ? "heart.fill" : "heart")
                        .foregroundColor(.red)
                }
                .accessibilityLabel(Text(recipesVM.isFavorite(id: recipe.id) ? "Remove from favorites" : "Add to favorites"))
            }
        }
    }
}

struct RecipeView_Previews: PreviewProvider {
    static var previews: some View {
        RecipeView(recipe: Recipe.all[0])
            .environmentObject(RecipesViewModel())   //  inject for preview
    }
}
