//
//  AIDemoView.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2025/08/25.
//

import SwiftUI

struct AIDemoView: View {
    @State private var showAIChat = false
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "brain.head.profile")
                .font(.system(size: 60))
                .foregroundColor(.blue)
            
            Text("AI Recipe Assistant")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Get personalized recipe suggestions based on your available ingredients")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            VStack(alignment: .leading, spacing: 12) {
                FeatureRow(icon: "sparkles", title: "Smart Suggestions", description: "AI analyzes your ingredients and suggests perfect recipes")
                FeatureRow(icon: "clock", title: "Quick & Easy", description: "Get instant recipe ideas in seconds")
                FeatureRow(icon: "heart", title: "Personalized", description: "Recipes tailored to your available ingredients")
            }
            .padding()
            .background(Color(UIColor.systemGray6))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .padding(.horizontal)
            
            Button(action: {
                showAIChat = true
            }) {
                HStack {
                    Image(systemName: "message.fill")
                    Text("Start Chatting with AI")
                }
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .padding(.horizontal)
            
            if !APIConfiguration.isConfigured {
                VStack(spacing: 8) {
                    Text("⚠️ Setup Required")
                        .font(.headline)
                        .foregroundColor(.orange)
                    
                    Text("Please configure your Grok AI API key to use this feature")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding()
                .background(Color.orange.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .padding(.horizontal)
            }
            
            Spacer()
        }
        .padding()
        .sheet(isPresented: $showAIChat) {
            AIChatView()
        }
    }
}

struct FeatureRow: View {
    let icon: String
    let title: String
    let description: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.blue)
                .frame(width: 30)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.headline)
                Text(description)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
    }
}

#Preview {
    AIDemoView()
}

