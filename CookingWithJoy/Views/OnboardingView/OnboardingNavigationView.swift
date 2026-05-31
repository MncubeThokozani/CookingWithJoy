//
//  OnboardingNavigationView.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2025/08/25.
//
import SwiftUI

let onboardingCompletedKey = "onboardingCompleted"

struct OnboardingNavigationView: View {
    @State private var hasCompletedOnboarding: Bool = UserDefaults.standard.bool(forKey: onboardingCompletedKey)

    var body: some View {
        NavigationStack {
            if hasCompletedOnboarding {
                MainTabView()
            } else {
                OnboardingView(hasCompletedOnboarding: $hasCompletedOnboarding)
            }
        }
    }
}
