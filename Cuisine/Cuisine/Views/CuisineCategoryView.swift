//
//  ContentView.swift
//  Cuisine
//
//  Created by Christian Ruiz Mendez on 4/24/25.
//

import SwiftUI

struct ContentView: View {
    var categories = ["American", "Italian", "Mexican", "Japanese", "Korean", "Mediteranean"]
    @State private var selectedCategory: String? = nil
    var body: some View {
        NavigationStack{
            ForEach(categories, id: \.self) { category in
                NavigationLink{
                    CuisineFoodView(category: category)
                } label: {
                    CategoryRow(category: category)
                    
                }
                
            }
        }
    }
}

#Preview {
    ContentView()
}

// Start Order
// - What is Around me whatever is closest - search by location
// - I know what kind of food - search by cuisine
// - I know exactly what meal I want - 

