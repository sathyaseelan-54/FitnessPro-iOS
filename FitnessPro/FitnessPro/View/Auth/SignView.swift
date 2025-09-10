//
//  SignView.swift
//  FitnessPro
//
//  Created by Sathya on 04/09/25.
//

import SwiftUI

struct SignView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var navigateToSignIn = false
    @State private var navigateToSignUp = false
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Spacer()
                
                Text("Sign In To Sandow")
                    .font(.title)
                    .bold()
                    .foregroundStyle(.white)
                Text("Let’s personalize your fitness with AI")
                    .foregroundColor(.gray)
                
                VStack(alignment: .leading,spacing: 24) {
                    VStack(alignment: .leading) {
                        Text("Email Address")
                            .bold()
                            .foregroundStyle(.white)
                        CustomTextField(text: $email, placeholder: "Email Address", icon: "envelope", isSecure: false)
                    }
                    
                    VStack(alignment: .leading) {
                        Text("Password")
                            .bold()
                            .foregroundStyle(.white)
                        CustomTextField(text: $password, placeholder: "Password", icon: "lock", isSecure: true)
                    }
                    
                    PrimaryButton(title: "Sign In", action: {
                        navigateToSignIn = true
                        print("Login with \(email) and \(password)")
                    })
                    
                    NavigationLink("", destination: HomeView()
                        .navigationBarBackButtonHidden(true),
                                   isActive: $navigateToSignIn)
                    
                }
                
                HStack(spacing: 20) {
                    SocialButton(icon: "camera", action: {
                        
                    })
                    SocialButton(icon: "link", action: {
                        
                    })
                    SocialButton(icon: "f.circle", action: {
                        
                    })
                }
                
                Spacer()
                
                HStack{
                    Text("Don’t have an account?")
                        .foregroundColor(.white)
                    Button("Sign Up") {
                        navigateToSignUp = true
                    }.foregroundColor(.orange)
                    
                    NavigationLink("", destination: SignUpView()
                        .navigationBarBackButtonHidden(true),
                                   isActive: $navigateToSignUp)
                }
                
                Button("Forgot Password?") {
                    
                }
                .foregroundColor(.orange)
            }
            .padding()
            
            .background(Color.black.edgesIgnoringSafeArea(.all))
        }
    }
}

#Preview {
    SignView()
}
