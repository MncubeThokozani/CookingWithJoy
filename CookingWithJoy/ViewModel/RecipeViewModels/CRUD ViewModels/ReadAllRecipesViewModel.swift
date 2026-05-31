//
//  ReadAllRecipesViewModel.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2026/01/28.
//

import Foundation
import RealmSwift

class ReadAllRecipesViewModel: ObservableObject {
    private let recipeRepository: RecipeRepositoryProtocol
    private let categoryRepository: CategoryRepositoryProtocol
    private var notificationToken: NotificationToken?
    private var categoryToken: NotificationToken?
    
    @Published var recipe: [Recipe] = []
    @Published var categories: [Category] = []
    @Published var showRecipe = false
    @Published var showAddCategory = false
    @Published var errorMessage: String? = nil
    @Published var selectedCategory: Category? {
        didSet {
            observeRecipe()
        }
    }
    
    init(recipeRepository: RecipeRepositoryProtocol, categoryRepository: CategoryRepositoryProtocol) {
        self.recipeRepository = recipeRepository
        self.categoryRepository = categoryRepository
        self.categories = Array(categoryRepository.readCategories())
        observeCategories()
    }
    
    private func observeCategories() {
        let results = categoryRepository.readCategories()
        categoryToken?.invalidate() 
        categoryToken =  results.observe {[weak self] changes in
            switch changes {
            case .initial(let results), .update(let results, _, _, _):
                DispatchQueue.main.async {
                    self?.categories = Array(results)
                }
            case .error(_):
                self?.errorMessage = "Failed to fetch the Categories"
            }
        }
        
    }
    
    private func observeRecipe() {
        notificationToken?.invalidate()
        
        guard let category = selectedCategory else {
            DispatchQueue.main.async {
                self.recipe = []
            }
            return
        }
        
        let results = recipeRepository.readRecipes(for: category)
        notificationToken = results.observe { [weak self] changes in
            switch changes {
            case .initial(let results), .update(let results, _, _, _):
                DispatchQueue.main.async {
                    self?.recipe = Array(results)
                }
            case .error(_):
                self?.errorMessage = "Failed to fetch the Recipes"
            }
        }
    }
    
    func toggleRecipeComplete(_ recipe: Recipe) {
        do {
            try recipeRepository.toggleDone(for: recipe)
        } catch {
            errorMessage = "Failed to updated recipe"
        }
    }
    deinit {
        notificationToken?.invalidate()
        categoryToken?.invalidate()
    }
}
