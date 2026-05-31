//
//  Message.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2025/10/08.
//

import Foundation

struct Message: Identifiable, Equatable {
    let id = UUID()
    let text: String
    let isUser: Bool
}
