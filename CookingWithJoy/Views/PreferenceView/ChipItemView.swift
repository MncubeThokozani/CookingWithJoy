//
//  ChipItemView.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2025/08/25.
//
import SwiftUI

struct ChipItem: Identifiable {
    let id = UUID()
    let title: String
    let iconName: String
    let color: Color
    
    var image: Image {
        if UIImage(systemName: iconName) != nil {
            return Image(systemName: iconName)
        } else {
            return Image(iconName)
        }
    }
}
