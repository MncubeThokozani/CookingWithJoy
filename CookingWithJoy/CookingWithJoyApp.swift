//
//  CookingWithJoyApp.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2025/08/25.
//

import SwiftUI

@main
struct CookingWithJoyApp: App {
    var body: some Scene {
        WindowGroup {
            OnboardingNavigationView()
                .environment(\.dependencies, .live)
        }
    }
}
struct MainTabView: View {
    @Environment(\.dependencies) private var dependencies
    
    var body: some View {
        TabView {
            HomeRecipesView()
                .tabItem {
                    Image(systemName: "fork.knife")
                    Text("Recipes")
                }
            AddRecipeView(dependencies: dependencies)
                .tabItem {
                    Image(systemName: "frying.pan.fill")
                    Text("Add")
                }
            AiChatView(viewModel: RecipeChatViewModel(messages: [], ai: dependencies.aiClient))
                .tabItem {
                    Image(systemName: "brain.head.profile")
                    Text("AI Chef")
                }
            ProfileView()
                .tabItem {
                    Image(systemName: "person.fill")
                    Text("You")
                }
        }.navigationBarBackButtonHidden(true)
    }
}
