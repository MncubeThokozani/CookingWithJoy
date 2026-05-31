//
//  Prot.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2026/01/12.
//

import Foundation
import RealmSwift

protocol RecipeStorageProtocol {
    func save<T: Object>(_ object: T) throws
    func fetch<T: Object>(_ object: T.Type) -> Results<T>
    func delete<T: Object>(_ object: T) throws
    func update<T: Object>(_ object: T) throws
}

protocol RecipeRepositoryProtocol {
    func addRecipe(to category: Category, recipe: Recipe) throws
    func readRecipes(for category: Category) -> Results<Recipe>
    func updateRecipe(_ recipe: Recipe) throws
    func deleteRecipe(_ recipe: Recipe) throws
    func toggleDone(for recipe: Recipe) throws
    func updateRecipeContent(_ recipe: Recipe, title: String, recipeDescription: String, ingridents: String, recipeInstructions: String) throws
    func moveRecipeCategory(_ recipe: Recipe, to newCategory: Category) throws
}

protocol CategoryRepositoryProtocol {
    func addCategory(name: String) throws
    func readCategories() -> Results<Category>
    func delete(category: Category) throws
    func addCategory(_ category: Category) throws
}

protocol NetworkSession {
    func dataTask(
        with request: URLRequest,
        completionHandler: @Sendable @escaping (Data?, URLResponse?, Error?) -> Void
    ) -> URLSessionDataTask
}

protocol ChatAIClient {
    func send(prompt: String, completion: @escaping (String) -> Void)
}

protocol RecipeDependencies {
    var recipeRepository: RecipeRepositoryProtocol { get }
    var categoryRepository: CategoryRepositoryProtocol { get }
}
