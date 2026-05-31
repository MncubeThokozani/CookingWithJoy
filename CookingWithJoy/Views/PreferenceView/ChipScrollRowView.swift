//
//  ChipScrollRowView.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2025/08/25.
//
import SwiftUI
struct ChipScrollRow: View {
    let category: String
    let items: [ChipItem]
    @Binding var selectedItems: [String: Set<String>]

    private let chipSpacing: CGFloat = 12
    private let sidePadding: CGFloat = 16

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: chipSpacing) {
                Color.clear.frame(width: sidePadding)
                ForEach(items) { item in
                    ChipView(
                        text: item.title,
                        iconName: item.iconName,
                        color: item.color,
                        isSelected: selectedItems[category, default: []].contains(item.title)
                    )
                    .onTapGesture {
                        toggleSelection(for: item.title)
                    }
                }
                Color.clear.frame(width: sidePadding)
            }
            .padding(.vertical, 4)
        }
        .frame(height: 60)
    }

    private func toggleSelection(for item: String) {
        if selectedItems[category, default: []].contains(item) {
            selectedItems[category]?.remove(item)
        } else {
            selectedItems[category, default: []].insert(item)
        }
    }
}

