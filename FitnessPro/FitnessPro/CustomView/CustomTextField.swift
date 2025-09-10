//
//  CustomTextField.swift
//  FitnessPro
//
//  Created by Sathya on 04/09/25.
//

import SwiftUI

struct CustomTextField: View {
    @Binding var text: String
    
    var placeholder: String
    var icon: String
    var isSecure: Bool = false
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.white)
            if isSecure {
                SecureField(placeholder, text: $text)
                    .autocapitalization(.none)
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(.white)
            } else {
                TextField(placeholder, text: $text)
                    .autocapitalization(.none)
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)
                    .font(.system(size: 18, weight: .regular))
                    .foregroundColor(.white)
                    
            }
        }
        .padding()
        .background(Color.black.opacity(0.7))
        .cornerRadius(19)
        .overlay(
            RoundedRectangle(cornerRadius: 19)
                .stroke(Color.orange,lineWidth: 2)
        )
        
    }
}

#Preview {
    CustomTextField(text: .constant("email@example.com"), placeholder: "", icon: "person.fill")
}

struct PrimaryButton: View {
    var title: String
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Text(title)
                    .bold()
                    .font(.system(size: 20))
                Image(systemName: "chevron.right")
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity,maxHeight: 35)
            .padding()
            .background(Color.orange)
            .cornerRadius(19)
        }
    }
}

#Preview {
    PrimaryButton(title: "Sign In", action: {})
}

struct SocialButton: View {
    var icon: String
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.title2)
                .padding()
                .background(Color.black.opacity(0.4))
                .clipShape(Circle())
                .foregroundColor(.white)
                
        }
    }
}
