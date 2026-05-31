//
//  DeleteRecipeViewModel.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2026/01/28.
//

import Foundation



class DeleteRecipeViewModel: ObservableObject {
    private let recipeRepository: RecipeRepositoryProtocol
    
    @Published var errorMessage: String = ""
    
    var recipe: Recipe
    
    init(recipeRepository: RecipeRepositoryProtocol, recipe: Recipe) {
        self.recipeRepository = recipeRepository
        self.recipe = recipe
    }
    
    func deleteRecipe() {
        do {
            try recipeRepository.deleteRecipe(recipe)
        }
        catch  {
            errorMessage = "Failed to delete recipe."
        }
    }
}
