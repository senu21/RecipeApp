import SwiftUI

struct AddRecipeView: View {
    @EnvironmentObject var recipesVM: RecipesViewModel

    @State private var name: String = ""
    @State private var selectedCategory: Category = .main
    @State private var description: String = ""
    @State private var ingredients: String = ""
    @State private var directions: String = ""

    @State private var createdRecipe: Recipe?
    @State private var showRecipeDetail = false

    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Name")) {
                    TextField("Recipe Name", text: $name)
                }

                Section(header: Text("Category")) {
                    Picker("Category", selection: $selectedCategory) {
                        ForEach(Category.allCases, id: \.self) { category in
                            Text(category.rawValue).tag(category)
                        }
                    }
                    .pickerStyle(.menu)
                }

                Section(header: Text("Description")) {
                    TextEditor(text: $description)
                        .frame(height: 100)
                }

                Section(header: Text("Ingredients")) {
                    TextEditor(text: $ingredients)
                        .frame(height: 100)
                }

                Section(header: Text("Directions")) {
                    TextEditor(text: $directions)
                        .frame(height: 150)
                }
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button {
                        dismiss()   // just close without saving
                    } label: {
                        Label("Cancel", systemImage: "xmark")
                            .labelStyle(.iconOnly)
                    }
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        saveRecipe()
                    } label: {
                        Label("Done", systemImage: "checkmark")
                            .labelStyle(.iconOnly)
                    }
                    .disabled(name.isEmpty)
                }
            }
            .navigationTitle("New Recipe")
            .navigationBarTitleDisplayMode(.inline)
            // after saving, navigate to detail
            .sheet(item: $createdRecipe) { recipe in
                RecipeView(recipe: recipe)
                    .toolbar {
                        ToolbarItem(placement: .navigationBarLeading) {
                            Button("Done") {
                                dismiss()  // dismiss AddRecipeView sheet → back to Home
                            }
                        }
                    }
            }
        }
        .navigationViewStyle(.stack)
    }
}

extension AddRecipeView {
    private func saveRecipe() {
        let recipe = Recipe(
            name: name,
            image: "",
            description: description,
            ingredients: ingredients,
            directions: directions,
            category: selectedCategory.rawValue,
            url: ""
        )
        recipesVM.addRecipe(recipe: recipe)
        createdRecipe = recipe
    }
}
