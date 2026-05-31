//
//  RecipeRepository.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2026/01/28.
//

import RealmSwift

class RecipeRepository: RecipeRepositoryProtocol {
    private let storage: RecipeStorage
    
    init(storage: RecipeStorage) {
        self.storage = storage
    }
    
    func addRecipe(to category: Category, recipe: Recipe) throws {
        try storage.addRecipe(to: category, recipe: recipe)
    }
    
    func readRecipes(for category: Category) -> RealmSwift.Results<Recipe> {
        return storage.readRecipes(for: category)
    }
    
    func updateRecipe(_ recipe: Recipe) throws {
        try storage.updateRecipe(recipe)
    }
    
    func deleteRecipe(_ recipe: Recipe) throws {
        try storage.deleteRecipe(recipe)
    }
    
    func toggleDone(for recipe: Recipe) throws {
        try storage.toggleDone(for: recipe)
    }
    
    func updateRecipeContent(_ recipe: Recipe, title: String, recipeDescription: String, ingridents: String, recipeInstructions: String) throws {
        try storage.updateRecipeContent(recipe, title: title, recipeDescription: recipeDescription, ingridents: ingridents, recipeInstructions: recipeInstructions)
    }
    
    func moveRecipeCategory(_ recipe: Recipe, to newCategory: Category) throws {
        try storage.moveRecipeCategory(recipe, to: newCategory)
    }
}
