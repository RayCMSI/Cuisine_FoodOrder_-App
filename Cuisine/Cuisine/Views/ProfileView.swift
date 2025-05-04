//
//  ProfileView.swift
//  Cuisine
//
//  Created by posin piyapitakwong on 1/5/2568 BE.
//

import SwiftUI
import FirebaseAuth


struct ProfileView: View {
    @EnvironmentObject var viewModel: AppViewModel
    
    private var displayName: String {
        Auth.auth().currentUser?.displayName ?? "Your Name"
    }
    
    private var email: String {
        Auth.auth().currentUser?.email ?? ""
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    HStack(spacing: 16) {
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 64, height: 64)
                            .foregroundColor(.blue)
                        
                        VStack(alignment: .leading){
                            Text(displayName)
                                .font(.title3)
                                .bold()
                            if !email.isEmpty {
                                Text(email)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                    .padding(.vertical, 8)
                }
                Section {
                    NavigationLink(destination: OrderHistoryView()) {
                        Label("Order History", systemImage: "clock.arrow.circlepath")
                    }
                }
                Section {
                    Button(role: .destructive){
                        viewModel.signOut()
                    } label: {
                        Text("Sign out")
                    }
                }
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
            .listStyle(.insetGrouped)
           
        }
    }
}

#Preview {
    ProfileView()
}
