//
//  AiChatView.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2025/09/25.
//

import SwiftUI

struct AiChatView: View {
    @StateObject private var viewModel: RecipeChatViewModel
    @State private var inputText: String = ""
    @State private var inputTextHeight: CGFloat = 40
    @Environment(\.dismiss) private var dismiss
    
    init(viewModel: RecipeChatViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        VStack {
            header
            
            ScrollViewReader { proxy in
                ScrollView {
                    VStack {
                        ForEach(viewModel.messages) { message in
                            ChatBubbleView(message: message)
                        }
                        Color.clear
                            .frame(height: 1)
                            .id("bottom")
                    }
                    .onChange(of: viewModel.messages) {
                        withAnimation {
                            proxy.scrollTo("bottom", anchor: .bottom)
                        }
                    }
                }
            }
            
            inputBar
        }
        .padding(.bottom, 5)
        .navigationBarBackButtonHidden(true)
    }
    
    private var header: some View {
        HStack {
            Text("Recipe Chat")
                .font(.system(size: 30, weight: .bold))
                .padding()
            
            Spacer()
        }
    }
    
    private var inputBar: some View {
        HStack(alignment: .bottom, spacing: 8) {
            ZStack(alignment: .topLeading) {
                if inputText.isEmpty {
                    Text("Chat...")
                        .foregroundColor(.gray)
                        .padding(14)
                }
                
                Text(inputText)
                    .font(.body)
                    .foregroundColor(.clear)
                    .padding(14)
                    .background(GeometryReader { geo in
                        Color.clear.onAppear {
                            inputTextHeight = geo.size.height
                        }.onChange(of: inputText) {
                            inputTextHeight = geo.size.height
                        }
                    })
                
                TextEditor(text: $inputText)
                    .frame(height: min(max(40, inputTextHeight), 120))
                    .padding(8)
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                    )
            }
            Button(action: {
                viewModel.sendIngredients(inputText)
                inputText = ""
            }) {
                Image(systemName: "paperplane.fill")
                    .foregroundColor(.blue)
                    .padding(8)
            }
        }
        .padding()
        .background(.ultraThinMaterial.opacity(0.3))
        .cornerRadius(12)
        .padding(.horizontal)
    }
}

struct ChatBubbleView: View {
    let message: Message
    
    var body: some View {
        HStack {
            if message.isUser {
                Spacer()
                Text(message.text)
                    .padding()
                    .background(Color.orange)
                    .foregroundColor(.white)
                    .cornerRadius(16)
                    .frame(maxWidth: 250, alignment: .trailing)
            } else {
                Text(message.text)
                    .padding()
                    .background(Color.yellow.opacity(0.3))
                    .foregroundColor(.black)
                    .cornerRadius(16)
                    .frame(maxWidth: 250, alignment: .leading)
                Spacer()
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 4)
    }
}

