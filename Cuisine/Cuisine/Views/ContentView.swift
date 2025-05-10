//
//  ContentView.swift
//  Cuisine
//
//  Created by posin piyapitakwong on 4/5/2568 BE.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var categories = Categories()

   
    var body: some View {
        
        
        let previewViewModel = AppViewModel()
        let categories = Categories()
            return LoginPage()
                .environmentObject(previewViewModel)
                .environmentObject(categories)
        

    }
}

#Preview {
    ContentView()
    
}

// Start Order
// - What is Around me whatever is closest - search by location
// - I know what kind of food - search by cuisine
// - I know exactly what meal I want -
