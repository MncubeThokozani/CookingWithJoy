//
//  GroqAIService.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2025/08/25.
//

import Foundation

// MARK: - Data Models
struct ChatMessage: Identifiable, Codable {
    let id = UUID()
    let content: String
    let isUser: Bool
    let timestamp: Date = Date()
}

struct AIRecipe: Identifiable, Codable {
    let id = UUID()
    let name: String
    let description: String
    let ingredients: [String]
    let instructions: [String]
    let category: String
    let cookingTime: String
    let difficulty: String
    let servings: Int
}

struct GroqAPIRequest: Codable {
    let model: String
    let messages: [GroqMessage]
    let temperature: Double
    let maxTokens: Int
    
    enum CodingKeys: String, CodingKey {
        case model, messages, temperature
        case maxTokens = "max_tokens"
    }
}

struct GroqMessage: Codable {
    let role: String
    let content: String
}

struct GroqAPIResponse: Codable {
    let choices: [GroqChoice]
}

struct GroqChoice: Codable {
    let message: GroqMessage
}

// MARK: - Groq AI Service
class GroqAIService: ObservableObject {
    @Published var messages: [ChatMessage] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let apiKey = APIConfiguration.groqAPIKey
    private let baseURL = APIConfiguration.baseURL
    
    init() {
        // Add welcome message
        messages.append(ChatMessage(content: "Hi! I'm your AI cooking assistant. Tell me what ingredients you have, and I'll suggest some delicious recipes for you! 🍳", isUser: false))
    }
    
    func sendMessage(_ content: String) {
        // Add user message
        let userMessage = ChatMessage(content: content, isUser: true)
        messages.append(userMessage)
        
        // Check if API is configured
        guard APIConfiguration.isConfigured else {
            let configMessage = ChatMessage(content: "⚠️ AI Assistant is not configured yet. Please set up your Groq AI API key to use this feature.\n\n\(APIConfiguration.setupInstructions)", isUser: false)
            messages.append(configMessage)
            return
        }
        
        // Show loading
        isLoading = true
        errorMessage = nil
        
        // Create API request
        let systemPrompt = """
        You are a helpful cooking assistant. When users provide ingredients, suggest 2-3 specific recipes they can make with those ingredients. 
        For each recipe, provide:
        1. Recipe name
        2. Brief description
        3. List of ingredients (including quantities)
        4. Step-by-step cooking instructions
        5. Cooking time
        6. Difficulty level
        7. Number of servings
        8. Category (Breakfast, Lunch, Dinner, Side Dish, Dessert)
        
        Format your response as JSON with this structure:
        {
            "recipes": [
                {
                    "name": "Recipe Name",
                    "description": "Brief description",
                    "ingredients": ["ingredient 1", "ingredient 2"],
                    "instructions": ["step 1", "step 2"],
                    "category": "Category",
                    "cookingTime": "X minutes",
                    "difficulty": "Easy/Medium/Hard",
                    "servings": 4
                }
            ]
        }
        
        If the user doesn't provide ingredients, ask them to list what they have available.
        """
        
        let request = GroqAPIRequest(
            model: APIConfiguration.model,
            messages: [
                GroqMessage(role: "system", content: systemPrompt),
                GroqMessage(role: "user", content: content)
            ],
            temperature: APIConfiguration.temperature,
            maxTokens: APIConfiguration.maxTokens
        )
        
        // Make API call
        makeAPIRequest(request)
    }
    
    private func makeAPIRequest(_ request: GroqAPIRequest) {
        guard let url = URL(string: baseURL) else {
            handleError("Invalid API URL")
            return
        }
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "POST"
        urlRequest.setValue("application/json", forHTTPHeaderField: "Content-Type")
        urlRequest.setValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")
        
        do {
            urlRequest.httpBody = try JSONEncoder().encode(request)
        } catch {
            handleError("Failed to encode request: \(error.localizedDescription)")
            return
        }
        
        URLSession.shared.dataTask(with: urlRequest) { [weak self] data, response, error in
            DispatchQueue.main.async {
                self?.isLoading = false
                
                if let error = error {
                    self?.handleError("Network error: \(error.localizedDescription)")
                    return
                }
                
                guard let data = data else {
                    self?.handleError("No data received")
                    return
                }
                
                self?.handleAPIResponse(data)
            }
        }.resume()
    }
    
    private func handleAPIResponse(_ data: Data) {
        do {
            let response = try JSONDecoder().decode(GroqAPIResponse.self, from: data)
            
            if let choice = response.choices.first {
                let aiMessage = ChatMessage(content: choice.message.content, isUser: false)
                messages.append(aiMessage)
            } else {
                handleError("No response from AI")
            }
        } catch {
            handleError("Failed to decode response: \(error.localizedDescription)")
        }
    }
    
    private func handleError(_ message: String) {
        errorMessage = message
        let errorChatMessage = ChatMessage(content: "Sorry, I encountered an error: \(message)", isUser: false)
        messages.append(errorChatMessage)
    }
    
    func clearChat() {
        messages.removeAll()
        messages.append(ChatMessage(content: "Hi! I'm your AI cooking assistant. Tell me what ingredients you have, and I'll suggest some delicious recipes for you! 🍳", isUser: false))
    }
}
