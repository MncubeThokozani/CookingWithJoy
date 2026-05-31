//
//  Recipe.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2026/01/12.
//

import Foundation
import RealmSwift

class Recipe: Object, Identifiable {
    @objc dynamic var id = UUID().uuidString
    @objc dynamic var title: String = ""
    @objc dynamic var recipeDescription: String = ""
    @objc dynamic var ingridents: String = ""
    @objc dynamic var instructions: String = ""
    @objc dynamic var category: Category? = nil
    @objc dynamic var dateAdded: Date? = Date()
    @objc dynamic var isComplete: Bool = false
    
    
    let parentCategory = LinkingObjects(fromType: Category.self, property: "items")
    
    override static func primaryKey() -> String? {
        return "id"
    }
}

class Category: Object, ObjectKeyIdentifiable {
    @objc dynamic var id = UUID().uuidString
    @objc dynamic var name: String = ""
    @objc dynamic var updatedAt: Date = Date()
    let items = List<Recipe>()
    
    override static func primaryKey() -> String? {
        return "id"
    }
}
