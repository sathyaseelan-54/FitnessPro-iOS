//
//  SignUpView.swift
//  FitnessPro
//
//  Created by Sathya on 04/09/25.
//

import SwiftUI

struct SignUpView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var confirmPassword: String = ""
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Spacer()
                
                Text("Sign Up For Free")
                    .font(.title)
                    .bold()
                    .foregroundStyle(.white)
                Text("Quickly make your account in 1 minute")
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
                    
                    VStack(alignment: .leading) {
                        Text("Confirm Password")
                            .bold()
                            .foregroundStyle(.white)
                        CustomTextField(text: $password, placeholder: "Password", icon: "lock", isSecure: true)
                    }
                    
                    PrimaryButton(title: "Sign Up", action: {
                        print("Login with \(email) and \(password)")
                    })
                }
                
                
                Spacer()
                
                HStack{
                    Text("Already have an account?")
                        .foregroundColor(.white)
                    Button("Sign In.") {
                        
                    }.foregroundColor(.orange)
                }
            }
            .padding()
            
            .background(Color.black.edgesIgnoringSafeArea(.all))
        }
    }
}

#Preview {
    SignUpView()
}
