//
//  CategoriesView.swift
//  RecipeApp4
//
//  Created by Senuri on 2025-08-19.
//

import SwiftUI

struct CategoriesView: View {
    var body: some View {
        NavigationView {
            List {
                // Use id: \.self since Category is not Identifiable
                ForEach(Category.allCases) { category in
                    NavigationLink {
                        // Navigate to CategoryView directly
                        CategoryView(category: category)
                    } label: {
                        Text(category.rawValue)
                            .font(.headline)
                    }
                }
            }
            .navigationTitle("Categories")
        }
        .navigationViewStyle(.stack)
    }
}

struct CategoriesView_Previews: PreviewProvider {
    static var previews: some View {
        CategoriesView()
    }
}
