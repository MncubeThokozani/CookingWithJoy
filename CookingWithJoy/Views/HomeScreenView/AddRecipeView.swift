//
//  AddRecipeView.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2025/08/25.
//

import SwiftUI

struct AddRecipeView: View {
    private let dependencies: AppDependencies
    @State private var showAddRecipeForm = false
    @State private var showAIChat = false
    @StateObject private var readAllRecipesViewModel: ReadAllRecipesViewModel
    @State private var uiErrorMessage: String? = nil
    
    init(dependencies: AppDependencies = .live) {
        self.dependencies = dependencies
        _readAllRecipesViewModel = StateObject(
            wrappedValue: ReadAllRecipesViewModel(
                recipeRepository: dependencies.recipeRepository,
                categoryRepository: dependencies.categoryRepository
            )
        )
    }
    
    var body: some View {
        VStack {
            Spacer()
            VStack(alignment: .leading) {
                HStack(spacing: 20) {
                    Text("Add Your Craft🍲")
                        .font(.title)
                    
                    Spacer()
                    
                    Image(systemName: "square.and.pencil")
                        .resizable()
                        .frame(width: 30, height: 30)
                        .foregroundColor(.black)
                        .padding()
                        .onTapGesture {
                            showAddRecipeForm = true
                            
                        }
                }
                .padding(.horizontal)
                
                if let msg = uiErrorMessage {
                    Text(msg)
                        .foregroundColor(.red)
                        .padding(.horizontal)
                }
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        ForEach(readAllRecipesViewModel.recipe) { recipe in
                            VStack(alignment: .leading) {
                                Text(recipe.title.isEmpty ? "Untitled recipe" : recipe.title)
                                    .font(.headline)
                                Text(recipe.recipeDescription)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                                    .lineLimit(3)
                            }
                            .frame(maxWidth: .infinity, minHeight: 100, alignment: .topLeading)
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color(UIColor.systemBackground))
                                    .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                                    )
                            )
                            .padding(.horizontal)
                        }
                    }
                    .padding(.vertical)
                }
            }
            .padding(.horizontal)
            .sheet(isPresented: $showAddRecipeForm) {
                if let category = readAllRecipesViewModel.selectedCategory ?? readAllRecipesViewModel.categories.first {
                    AddRecipe(viewmodel: AddRecipeViewModel(recipeRepository: dependencies.recipeRepository, category: category))
                } else {
                    VStack(spacing: 16) {
                        Text("Add a category first")
                            .font(.headline)
                        Button("Create “General” category") {
                            createDefaultCategoryIfNeeded()
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .padding()
                }
            }
            .sheet(isPresented: $showAIChat) {
                AiChatView(viewModel: RecipeChatViewModel(messages: [], ai: dependencies.aiClient))
            }
            Spacer()
        }
        .onAppear {
            readAllRecipesViewModel.selectedCategory = readAllRecipesViewModel.selectedCategory ?? readAllRecipesViewModel.categories.first
        }
    }
    
    private func createDefaultCategoryIfNeeded() {
        uiErrorMessage = nil
        if readAllRecipesViewModel.categories.first(where: { $0.name == "General" }) != nil {
            readAllRecipesViewModel.selectedCategory = readAllRecipesViewModel.categories.first(where: { $0.name == "General" })
            return
        }
        do {
            try dependencies.categoryRepository.addCategory(name: "General")
        } catch {
            uiErrorMessage = "Failed to create category."
        }
    }
}
