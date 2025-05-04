//
//  ContentView.swift
//  Cuisine
//
//  Created by Christian Ruiz Mendez on 4/24/25.
//

import SwiftUI

struct ContentView: View {
   
    var body: some View {
        
        
        let previewViewModel = AppViewModel()

            return LoginPage()
                .environmentObject(previewViewModel)
        

    }
}

#Preview {
    ContentView()
}

// Start Order
// - What is Around me whatever is closest - search by location
// - I know what kind of food - search by cuisine
// - I know exactly what meal I want -


