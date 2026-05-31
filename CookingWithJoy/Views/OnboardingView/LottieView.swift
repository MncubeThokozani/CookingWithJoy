//
//  Untitled.swift
//  CookingWithJoy
//
//  Created by Thokozani Mncube on 2025/08/25.
//
import SwiftUI
import Lottie

struct LottieView: UIViewRepresentable {
    let animationName: String

    class Coordinator {
        var animationView: LottieAnimationView?
        var currentAnimationName: String?
    }

    func makeCoordinator() -> Coordinator {
        return Coordinator()
    }

    func makeUIView(context: Context) -> UIView {
        let containerView = UIView(frame: .zero)
        let animationView = LottieAnimationView(name: animationName)
        animationView.contentMode = .scaleAspectFit
        animationView.loopMode = .loop
        animationView.play()
        animationView.translatesAutoresizingMaskIntoConstraints = false

        context.coordinator.animationView = animationView
        context.coordinator.currentAnimationName = animationName

        containerView.addSubview(animationView)
        NSLayoutConstraint.activate([
            animationView.topAnchor.constraint(equalTo: containerView.topAnchor),
            animationView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor),
            animationView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            animationView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor)
        ])

        return containerView
    }

    func updateUIView(_ uiView: UIView, context: Context) {
        if context.coordinator.currentAnimationName != animationName {
            context.coordinator.animationView?.animation = LottieAnimation.named(animationName)
            context.coordinator.animationView?.play()
            context.coordinator.currentAnimationName = animationName
        }
    }
}
