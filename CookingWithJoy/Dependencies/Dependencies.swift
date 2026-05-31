//
//  Dependencies.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2026/01/26.
//

import RealmSwift
import SwiftUI

final class AppDependencies: RecipeDependencies {
    let recipeRepository: RecipeRepositoryProtocol
    let categoryRepository: CategoryRepositoryProtocol
    let aiClient: ChatAIClient

    private let storage: RecipeStorage

    init(storage: RecipeStorage) {
        self.storage = storage
        self.recipeRepository = RecipeRepository(storage: storage)
        self.categoryRepository = CategoryRepository(storage: storage)
        self.aiClient = AIApi()
    }

    static let live: AppDependencies = {
        AppDependencies(storage: RecipeStorage())
    }()

    static let preview: AppDependencies = {
        let config = Realm.Configuration(inMemoryIdentifier: "CookingWithJoy.preview.\(UUID().uuidString)")
        return AppDependencies(storage: RecipeStorage(configuration: config))
    }()
}

private struct AppDependenciesKey: EnvironmentKey {
    static let defaultValue: AppDependencies = .live
}

extension EnvironmentValues {
    var dependencies: AppDependencies {
        get { self[AppDependenciesKey.self] }
        set { self[AppDependenciesKey.self] = newValue }
    }
}

