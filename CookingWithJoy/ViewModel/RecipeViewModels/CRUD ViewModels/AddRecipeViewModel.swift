//
//  AddRecipe.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2026/01/28.
//

import Foundation

class AddRecipeViewModel: ObservableObject {
    @Published var recipeTitle: String = ""
    @Published var recipeDescription: String = ""
    @Published var recipeIngridents: String = ""
    @Published var recipeInstructions: String = ""
    @Published var dateAdded: Date = Date()
    @Published var errorMessage: String? = nil
    
    private let recipeRepository: RecipeRepositoryProtocol
    private let category: Category
    
    init(recipeRepository: RecipeRepositoryProtocol, category: Category) {
        self.category = category
        self.recipeRepository = recipeRepository
    }
    
    func addRecipe() {
        let title = recipeTitle.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !title.isEmpty else {
            errorMessage = "Recipe title should not be empty"
            return
        }
        
        let newRecipe = Recipe()
        newRecipe.title = title
        newRecipe.recipeDescription = recipeDescription
        newRecipe.ingridents = recipeIngridents
        newRecipe.instructions = recipeInstructions
        newRecipe.dateAdded = dateAdded
        
        do {
            try recipeRepository.addRecipe(to: category, recipe: newRecipe)
            recipeTitle = ""
            recipeDescription = ""
            recipeIngridents = ""
            recipeInstructions = ""
            dateAdded = Date()
            errorMessage = nil
        } catch {
            errorMessage = "Failed to add the recipe"
        }
    }
}
