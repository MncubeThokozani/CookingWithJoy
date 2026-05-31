//
//  RecipeStorage.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2026/01/26.
//

import Foundation
import RealmSwift

class RecipeStorage: RecipeStorageProtocol, RecipeRepositoryProtocol, CategoryRepositoryProtocol {
    
    
    private let realm: Realm
    
    init() {
        do {
            realm = try Realm()
        } catch {
            fatalError("Failed to initialize Realm: \(error)")
        }
    }
    
    init(configuration: Realm.Configuration) {
        do {
            realm = try Realm(configuration: configuration)
        } catch {
            fatalError("Failed to initialize Realm with configurations: \(error)")
        }
    }
    
    func save<T: Object>(_ object: T) throws {
        try realm.write {
            realm.add(object)
        }
    }
    
    func fetch<T: Object>(_ type: T.Type) -> RealmSwift.Results<T> {
        return realm.objects(type)
    }
    
    func delete<T: Object>(_ object: T) throws {
        try realm.write {
            realm.delete(object)
        }
    }
    
    func update<T: Object>(_ object: T) throws {
        try realm.write {
            realm.add(object, update: .modified)
        }
    }
    
    func addRecipe(to category: Category, recipe: Recipe) throws {
        try realm.write {
            recipe.category = category
            category.items.append(recipe)
            category.updatedAt = Date()
        }
    }
    
    func readRecipes(for category: Category) -> RealmSwift.Results<Recipe> {
        return category.items.sorted(byKeyPath: "dateAdded", ascending: true)
    }
    
    func updateRecipe(_ recipe: Recipe) throws {
        try realm.write {
            realm.add(recipe, update: .modified)
        }
    }
    
    func deleteRecipe(_ recipe: Recipe) throws {
        guard let recipe = realm.object(ofType: Recipe.self, forPrimaryKey: recipe.id) else {
            throw NSError(domain: "CookingWithJoy", code: 2, userInfo: [NSLocalizedDescriptionKey: "Recipe to delete is not found"])
        }
        
        try realm.write {
            if let category = recipe.category ?? recipe.parentCategory.first {
                category.updatedAt = Date()
                
                if let index = category.items.firstIndex(where: { $0.id == recipe.id}) {
                    category.items.remove(at: index)
                }
            }
            realm.delete(recipe)
        }
    }
    
    func toggleDone(for recipe: Recipe) throws {
        guard let recipe = realm.object(ofType: Recipe.self, forPrimaryKey: recipe.id) else {
            throw NSError(domain: "CookingWithJoy", code: 1, userInfo: [NSLocalizedDescriptionKey: "Recipe to update is not found"])
        }
        
        try realm.write {
            recipe.isComplete.toggle()
            if let category = recipe.category ?? recipe.parentCategory.first {
                category.updatedAt = Date()
            }
        }
    }
    
    func updateRecipeContent(_ recipe: Recipe, title: String, recipeDescription: String, ingridents: String, recipeInstructions: String) throws {
        try realm.write {
            recipe.title = title
            recipe.recipeDescription = recipeDescription
            recipe.ingridents = ingridents
            recipe.instructions = recipeInstructions
            if let category = recipe.category ?? recipe.parentCategory.first {
                category.updatedAt = Date()
            }
        }
    }
    
    func moveRecipeCategory(_ recipe: Recipe, to newCategory: Category) throws {
        guard let currentRecipe = realm.object(ofType: Recipe.self, forPrimaryKey: recipe.id) else {
            throw NSError(domain: "CookingWithJoy", code: 3, userInfo: [NSLocalizedDescriptionKey: "Recipe not found for move"])
        }
        
        try realm.write {
            if let oldCategory = currentRecipe.category ?? currentRecipe.parentCategory.first,
               let index = oldCategory.items.firstIndex(where: {$0.id == currentRecipe.id}) {
                oldCategory.items.remove(at: index)
                oldCategory.updatedAt = Date()
            }
            if !newCategory.items.contains(where: {$0.id == currentRecipe.id}) {
                newCategory.items.append(currentRecipe)
            }
            currentRecipe.category = newCategory
            newCategory.updatedAt = Date()
        }
    }
    
    func addCategory(name: String) throws {
        let category = Category()
        category.name = name
        
        try realm.write {
            realm.add(category)
        }
    }
    
    func readCategories() -> RealmSwift.Results<Category> {
        return realm.objects(Category.self).sorted(byKeyPath: "name")
    }
    
    func delete(category: Category) throws {
        try realm.write {
            realm.delete(category.items)
            realm.delete(category)
        }
    }
    
    func addCategory(_ category: Category) throws {
        try realm.write {
            realm.add(category)
        }
    }
}
