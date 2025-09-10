//
//  SplashView.swift
//  FitnessPro
//
//  Created by Sathya on 30/08/25.
//

import SwiftUI

struct SplashView: View {
    @State private var isActive: Bool = false
    var body: some View {
        ZStack {
            Color.splashBG
                .edgesIgnoringSafeArea(.all)
            VStack{
                Image("Logo")
                    .resizable()
                    .frame(width: 170, height: 170)
                    .padding()
                    .foregroundColor(.white)
                
                Text("Your personal AI fitness coach.")
                    .font(.system(size: 21, weight: .medium, design: .default))
                    .foregroundStyle(.white)
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                withAnimation {
                    isActive = true
                }
            }
        }
        .fullScreenCover(isPresented: $isActive) {
            OnboardView()
        }
    }
}

#Preview {
    SplashView()
}
