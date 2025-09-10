//
//  HomeView.swift
//  FitnessPro
//
//  Created by Sathya on 05/09/25.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        ZStack {
            Color.gray.opacity(0.2).ignoresSafeArea()
            
            DashboardHeaderView(username: "Sathya", profileImage: "onboard1", healthPercentage: 98, isPro: true, notificationCount: 5)
            
        }
        
        
    }
}

#Preview {
    HomeView()
}

struct DashboardHeaderView: View {
    var username: String
    var profileImage: String
    var healthPercentage: Int
    var isPro: Bool
    var notificationCount: Int
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 6) {
                Image(systemName: "calendar")
                    .foregroundColor(.gray)
                    .font(.title2)
                Text(Date.now.formatted(date: .abbreviated, time: .omitted))
                    .foregroundColor(.gray)
                    .font(.subheadline)
                Spacer()
                
                ZStack(alignment: .topTrailing) {
                    Button(action: {
                        print("Notifications tapped")
                    }) {
                        Image(systemName: "bell.fill")
                            
                            .foregroundColor(.white)
                            .padding()
                            .background(Color.gray.opacity(0.5))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    
                    if notificationCount > 0 {
                        Text("\(notificationCount)")
                            .font(.subheadline)
                            .foregroundColor(.white)
                            .padding(6)
                            .background(Color.orange)
                            .clipShape(Circle())
                            .offset(x:-3,y: 3)
                            
                    }
                }
            }
            
            HStack(alignment: .center, spacing: 12) {
                Image(profileImage)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 55,height: 55)
                    .clipShape(Circle())
                
                VStack(alignment: .leading, spacing: 12) {
                    Text("Hello, \(username)!")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                    HStack(spacing: 8) {
                        Label("\(healthPercentage)% Healthy", systemImage: "staroflife.fill")
                            .font(.caption)
                            .foregroundColor(.orange)
                        
                        if isPro {
                            Label("Pro", systemImage: "star.fill")
                                .font(.caption)
                                .foregroundColor(.blue)
                        }
                    }
                }
                Spacer()
                
            }
        }
        .padding()
        .background(Color.black)
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }
}

#Preview {
    DashboardHeaderView(username: "sathya", profileImage: "onboard1", healthPercentage: 98, isPro: true, notificationCount: 5)
}
