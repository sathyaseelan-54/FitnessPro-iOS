//
//  OnboardView.swift
//  FitnessPro
//
//  Created by Sathya on 30/08/25.
//

import SwiftUI

struct OnboardView: View {
    @State private var currentPage: Int = 0
    @State private var navigateToSignIn = false
    let pages: [OnboardPages] = [
        OnboardPages(image: "onboard1", title: "Personalized Fitness Plans", description: "Choose your own fitness journey with AI."),
        OnboardPages(image: "onboard2", title: "Extensive Workout Libraries", description: "Explore ~100K exercises made for you!"),
        OnboardPages(image: "onboard3", title: "Health Metrics &  Fitness Analytics", description: "Monitor your health profile with ease"),
        OnboardPages(image: "onboard4", title: "Nutrition & Diet Guidance", description: "Lose weight and get fit with sandow! "),
        OnboardPages(image: "onboard6", title: "Virtual AI Coach Mentoring", description: "Say goodbye to manual coaching!"),
        OnboardPages(image: "onboard5", title: "Welcome To FitnessPro!", description: "Your personal fitness AI Assistant"),
    ]
    var body: some View {
        NavigationStack {
            VStack{
                TabView(selection: $currentPage) {
                    ForEach(0..<pages.count,id: \.self) {  index in
                        
                        ZStack{
                            
                            Image(pages[index].image)
                                .resizable()
                                .scaledToFill()
                                .ignoresSafeArea()
                            
                            LinearGradient(
                                gradient: Gradient(colors: [Color.clear,Color.black.opacity(0.9)]), startPoint: .center, endPoint: .bottom
                            )
                            .ignoresSafeArea()
                            VStack{
                                Spacer()
                                VStack(spacing: 12) {
                                    Text(pages[index].title)
                                        .font(.system(size: 32, weight: .bold, design: .default))
                                        .fontWeight(.heavy)
                                        .multilineTextAlignment(.center)
                                        .foregroundColor(.white)
                                    Text(pages[index].description)
                                        .font(.title2)
                                        .foregroundColor(.white.opacity(0.9))
                                        .multilineTextAlignment(.center)
                                        .padding(.horizontal, 24)
                                    if currentPage == pages.count - 1 {
                                        Button(action: {
                                            navigateToSignIn = true
                                        }) {
                                            Text("Get Started")
                                                .font(.headline)
                                                .padding()
                                                .frame(maxWidth: .infinity)
                                                .background(Color.orange)
                                                .foregroundColor(.white)
                                                .cornerRadius(16)
                                                .padding(.horizontal, 100)
                                        }
                                        NavigationLink("", destination: SignView()
                                            .navigationBarBackButtonHidden(true),
                                                       isActive: $navigateToSignIn)
                                        .transition(.slide)
                                    }
                                }
                                .padding(.bottom, 150)
                            }
                            
                        }
                        .tag(index)
                    }
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .always))
                
                
                
            }
            .edgesIgnoringSafeArea(.all)
            
        }
        
    }
}

#Preview {
    OnboardView()
}

struct OnboardPages {
    let image: String
    let title: String
    let description: String
}
