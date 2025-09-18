//
//  CategoryView.swift
//  RecipeApp4
//
//  Created by Senuri on 2025-08-19.
//

import SwiftUI

struct CategoryView: View {
    @EnvironmentObject var recipesVM: RecipesViewModel

    var category: Category

    // Move computed property inside the struct
    var recipes: [Recipe] {
        return recipesVM.recipes.filter { $0.category == category.rawValue }
    }

    var body: some View {
        ScrollView {
            RecipeList(recipes: recipes)
        }
        .navigationTitle(category.rawValue + "s")
    }
}

struct CategoryView_Previews: PreviewProvider {
    static var previews: some View {
        CategoryView(category: .dessert)
            .environmentObject(RecipesViewModel())
    }
}
