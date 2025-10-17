//
//  SplashView.swift
//  dior_test_technique
//
//  Created by Damien Walerowicz on 17/10/2025.
//


import SwiftUI

struct SplashView: View {
    @State private var isActive = false
    @State private var opacity = 0.0
    
    var body: some View {
        ZStack {
            Color(.systemBackground)
                .ignoresSafeArea()
            
            VStack(spacing: 16) {
                Image(systemName: "leaf.circle.fill")
                    .resizable()
                    .frame(width: 100, height: 100)
                    .foregroundColor(.green)
                
                Text("PlantFinder")
                    .font(.largeTitle.bold())
                    .foregroundColor(.primary)
                
                Text("Découvre le monde des plantes 🌿")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            .opacity(opacity)
            .onAppear {
                withAnimation(.easeIn(duration: 1.0)) {
                    opacity = 1.0
                }
            }
        }
        .onAppear {
            // ⏳ Après 2 secondes, passe à la vue principale
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                withAnimation {
                    isActive = true
                }
            }
        }
        // ✅ Navigation vers la page de recherche
        .fullScreenCover(isPresented: $isActive) {
            PlantSearchRootView() // La vue principale (avec DI)
        }
    }
}