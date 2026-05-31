//
//  onBoardingView.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2025/08/25.
//
import SwiftUI
import Lottie

struct OnboardingView: View {
    @State var navigateToPreferences: Bool = false
    @Binding var hasCompletedOnboarding: Bool
    @State private var currentIndex = 0
    
    let onboardingCompletedKey = "onboardingCompleted"
    
    struct OnboardingPage {
        let animationName: String
        let title: String
        let subtitle: String
    }
    
    let pages = [
        OnboardingPage(animationName: "Cooking", title: "Cook with Joy", subtitle: "Discover new recipes and make healthy meals at home."),
        OnboardingPage(animationName: "Salad", title: "Eat Fresh", subtitle: "Stay healthy with fresh fruits and veggies."),
        OnboardingPage(animationName: "Decisions", title: "Make Smart Choices", subtitle: "Plan your meals and take control of your nutrition.")
    ]
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                LottieView(animationName: pages[currentIndex].animationName)
                    .frame(height: 300)
                    .gesture(
                        DragGesture()
                            .onEnded { value in
                                if value.translation.width < -100 {
                                    currentIndex = min(currentIndex + 1, pages.count - 1)
                                } else if value.translation.width > 100 {
                                    currentIndex = max(currentIndex - 1, 0)
                                }
                            }
                    )
                
                Text(pages[currentIndex].title)
                    .font(.title)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                
                Text(pages[currentIndex].subtitle)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
                HStack(spacing: 8) {
                    ForEach(0..<pages.count, id: \.self) { index in
                        Circle()
                            .fill(index == currentIndex ? Color.blue : Color.gray.opacity(0.5))
                            .frame(width: 10, height: 10)
                    }
                }
                .padding(.top, 16)
                
                if currentIndex == pages.count - 1 {
                    Button(action: {
                        
                        hasCompletedOnboarding = true
                        navigateToPreferences = true
                        UserDefaults.standard.set(true, forKey: onboardingCompletedKey)
                    }) {
                        Text("Get Started")
                            .fontWeight(.bold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                            .padding(.horizontal)
                    }
                    .padding(.top, 24)
                }
            }
            .padding()
            .navigationTitle("Cooking With Joy")
            .navigationDestination(isPresented: $navigateToPreferences){
                PreferenceScreenView()
            }
            
        }
    }
}

#Preview {
    OnboardingView(hasCompletedOnboarding: .constant(false))
}

