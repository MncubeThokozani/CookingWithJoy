//
//  ChatViewModel.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2025/09/25.
//

import Foundation

class RecipeChatViewModel: ObservableObject {
    @Published var messages: [Message] = []
    
    private let ai: ChatAIClient
    
    init(messages: [Message], ai: ChatAIClient) {
        self.messages = messages
        self.ai = ai
    }
    
    func sendIngredients(_ ingredients: String) {
        let trimmedIngredients = ingredients.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedIngredients.isEmpty else { return }
        let userMessage = Message(text: trimmedIngredients, isUser: true)
        DispatchQueue.main.async {
            self.messages.append(userMessage)
            self.messages.append(Message(text: "Looking for recipes...", isUser: false))
        }
        
        fetchRecipe(for: trimmedIngredients)
    }
    
    private func fetchRecipe(for ingredients: String) {
        ai.send(prompt: ingredients) { [weak self] aiResponse in
            DispatchQueue.main.async {
                if let last = self?.messages.last, last.isUser == false {
                    self?.messages.removeLast()
                }
                
                let responseMessage = Message(text: aiResponse, isUser: false)
                self?.messages.append(responseMessage)
            }
        }
    }
    
}
