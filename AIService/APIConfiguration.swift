//
//  APIConfiguration.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2025/08/25.
//

import Foundation

struct APIConfiguration {
    // MARK: - API Configuration
    static let groqAPIKey = "YOUR_GROQ_API_KEY_HERE"
    static let baseURL = "https://api.groq.com/openai/v1/chat/completions"
    static let model = "llama3-8b-8192"
    
    // MARK: - Request Configuration
    static let maxTokens = 2000
    static let temperature = 0.7
    
    // MARK: - Validation
    static var isConfigured: Bool {
        return !groqAPIKey.isEmpty && groqAPIKey != "YOUR_GROQ_API_KEY_HERE"
    }
    
    // MARK: - Instructions for Setup
    static let setupInstructions = """
    To use the AI Recipe Assistant feature:
    
    1. Sign up for Groq AI API access at https://console.groq.com
    2. Generate your API key from the API Keys section
    3. Replace "YOUR_GROQ_API_KEY_HERE" in APIConfiguration.swift with your actual API key
    4. Build and run the app
    
    The AI will then be able to suggest recipes based on your available ingredients!
    """
}
