//
//  CategoryRepository.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2026/01/28.
//

import Foundation
import RealmSwift

class CategoryRepository: CategoryRepositoryProtocol {
    private let storage: RecipeStorage
    
    init(storage: RecipeStorage) {
        self.storage = storage
    }
    
    func addCategory(name: String) throws {
        let category = Category()
        category.name = name
        try storage.save(category)
    }
    
    func readCategories() -> RealmSwift.Results<Category> {
        return storage.fetch(Category.self).sorted(byKeyPath: "name")
    }
    
    func delete(category: Category) throws {
        for item in category.items {
            try storage.delete(item)
        }
    }
    
    func addCategory(_ category: Category) throws {
        try storage.save(category)
    }
    
}
