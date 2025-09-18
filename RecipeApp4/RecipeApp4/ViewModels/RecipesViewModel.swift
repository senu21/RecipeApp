//
//  RecipesViewModel.swift
//  RecipeApp4
//

import Foundation

final class RecipesViewModel: ObservableObject {
    @Published private(set) var recipes: [Recipe] = []

    init() {
        recipes = Recipe.all   // your seed data
    }

    // MARK: - CRUD
    func addRecipe(recipe: Recipe) {
        recipes.append(recipe)
    }

    func deleteRecipe(recipe: Recipe) {
        if let index = recipes.firstIndex(where: { $0.id == recipe.id }) {
            recipes.remove(at: index)
        }
    }

    // MARK: - Favorites
    func toggleFavorite(id: UUID) {
        if let index = recipes.firstIndex(where: { $0.id == id }) {
            recipes[index].isFavorite.toggle()
        }
    }

    func isFavorite(id: UUID) -> Bool {
        recipes.first(where: { $0.id == id })?.isFavorite == true
    }

    var favoriteRecipes: [Recipe] {
        recipes.filter { $0.isFavorite }
    }

    // Lookup
    func recipe(withId id: UUID) -> Recipe? {
        recipes.first(where: { $0.id == id })
    }
}
