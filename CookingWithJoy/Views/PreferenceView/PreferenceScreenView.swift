//
//  PreferenceScreenView.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2025/08/25.
//
import SwiftUI
struct PreferenceScreenView: View {
    let preferences: [String: [ChipItem]] = [
        
        "Diet": [
            ChipItem(title: "Vegetarian", iconName: "vegetarian", color: .green),
            ChipItem(title: "Non-Vegetarian", iconName: "chicken", color: .red),
            ChipItem(title: "Vegan", iconName: "vegan", color: .orange),
            ChipItem(title: "Satvik", iconName: "lotus", color: .yellow)
        ],
        "Cuisine": [
            ChipItem(title: "African", iconName: "drum", color: .brown),
            ChipItem(title: "Asian", iconName: "noodles", color: .pink),
            ChipItem(title: "Indian", iconName: "curry", color: .green),
            ChipItem(title: "Mexican", iconName: "taco", color: .mint)
        ],
        "Other": [
            ChipItem(title: "Water", iconName: "drop.fill", color: .blue),
            ChipItem(title: "Juice", iconName: "cup.and.saucer.fill", color: .orange),
            ChipItem(title: "Soda", iconName: "sparkles", color: .purple),
            ChipItem(title: "Coffee", iconName: "cup.and.heat.waves.fill", color: .brown),
            ChipItem(title: "Tea", iconName: "leaf.fill", color: .green)
        ]
    ]
    
    @State private var selectedItems: [String: Set<String>] = [:]
    
    var body: some View {
        NavigationStack {
            VStack {
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        ForEach(preferences.keys.sorted(), id: \.self) { category in
                            VStack(alignment: .leading, spacing: 8) {
                                Text(category)
                                    .font(.headline)
                                    .padding(.horizontal)
                                
                                ChipScrollRow(
                                    category: category,
                                    items: preferences[category] ?? [],
                                    selectedItems: $selectedItems
                                )
                            }
                        }
                    }
                    .padding(.top)
                    .padding(.bottom, 80)
                }
                
                Spacer()
                
                NavigationLink(destination: HomeRecipesView()) {
                    Text("Next")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                        .padding(.horizontal)
                }
                .padding(.bottom, 20)
            }.navigationBarBackButtonHidden(true)
            .navigationTitle("Preferences")
        }
    }
}
#Preview{
    PreferenceScreenView()
}

