//
//  ChipView.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2025/08/25.
//
import SwiftUI

struct ChipView: View {
    let text: String
    let iconName: String
    let color: Color
    let isSelected: Bool

    var body: some View {
        HStack(spacing: 6) {
            icon
                .resizable()
                .scaledToFit()
                .frame(width: 18, height: 18)

            Text(text)
                .font(.system(size: 14, weight: .medium))
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 8)
        .background(isSelected ? color.opacity(0.2) : Color.blue.opacity(0.5))
        .foregroundColor(isSelected ? color : .primary)
        .cornerRadius(20)
        .scaleEffect(isSelected ? 1.2 : 1.0) // expand when selected
        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isSelected)
    }
    private var icon: Image {
        if UIImage(systemName: iconName) != nil {
            return Image(systemName: iconName)
        } else {
            return Image(iconName) 
        }
    }
}

