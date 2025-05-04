//
//  HomePage.swift
//  Cuisine
//
//  Created by posin piyapitakwong on 29/4/2568 BE.
//

import SwiftUI

struct HomePage: View {
    var categories = ["American", "Italian", "Mexican", "Japanese", "Korean", "Mediteranean"]
    @StateObject var viewModel = AppViewModel()
    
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
    HomePage()
}
