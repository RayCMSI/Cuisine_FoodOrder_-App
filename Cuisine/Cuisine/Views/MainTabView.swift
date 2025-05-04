//
//  MainTabView.swift
//  Cuisine
//
//  Created by posin piyapitakwong on 1/5/2568 BE.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            CuisineCategoryView()
                .tabItem{
                    Label("Cuisine", systemImage: "house.fill")
                }
            ProfileView()
                .tabItem{
                    Label("Profile", systemImage: "person.fill")
                }
        }
    }
}

#Preview {
    MainTabView()
        .environmentObject(Categories())
}
