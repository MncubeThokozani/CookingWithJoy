//
//  EditRecipeViewModel.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2026/01/28.
//

import Foundation
import SwiftUI

class UpdateRecipeViewModel: ObservableObject {
    @Published var recipeTitle: String
    @Published var recipeDescription: String
    @Published var recipeIngridents: String
    @Published var recipeInstructions: String
    @Published var dateAdded: Date
    @Published var selectedCategoryID: String? = nil
    @Published var categories: [Category] = []
    @Published var errorMessage: String = ""
    var recipe: Recipe
    
    private let recipeRepository: RecipeRepositoryProtocol
    private let categoryRepository: CategoryRepositoryProtocol
    
    
    init(
        recipe: Recipe,
        recipeRepository: RecipeRepositoryProtocol,
        categoryRepository: CategoryRepositoryProtocol
    ) {
        self.recipe = recipe
        self.recipeRepository = recipeRepository
        self.categoryRepository = categoryRepository
        self.recipeTitle = recipe.title
        self.recipeDescription = recipe.recipeDescription
        self.recipeIngridents = recipe.ingridents
        self.recipeInstructions = recipe.instructions
        self.dateAdded = recipe.dateAdded ?? Date()
        
        loadCategories()
    }
    
    func updateChanges() -> Bool {
        errorMessage = ""
        
        guard !recipeTitle.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            errorMessage = "Recipe title should not be empty."
            return false
        }
        
        guard
            let selectedID = selectedCategoryID,
            let newCategory = categories.first(where: { $0.id == selectedID })
        else {
            errorMessage = "Please select a category."
            return false
        }
        
        saveChanges(to: newCategory)
        return errorMessage.isEmpty
    }
    
    private func saveChanges(to newCategory: Category) {
        do {
            try recipeRepository.updateRecipeContent(
                recipe,
                title: recipeTitle,
                recipeDescription: recipeDescription,
                ingridents: recipeIngridents,
                recipeInstructions: recipeInstructions
            )
            
            if recipe.category?.id != newCategory.id {
                try recipeRepository.moveRecipeCategory(recipe, to: newCategory)
            }
        } catch {
            errorMessage = "Failed to update changes"
        }
    }
    
    func loadCategories() {
        let results = categoryRepository.readCategories()
        let allCategories = Array(results)
        
        categories = allCategories
        
        if let currentCategory = recipe.category ?? recipe.parentCategory.first {
            selectedCategoryID = currentCategory.id
        } else {
            selectedCategoryID = allCategories.first?.id
        }
    }
}
