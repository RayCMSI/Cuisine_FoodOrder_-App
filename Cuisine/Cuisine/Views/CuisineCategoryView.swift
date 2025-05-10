//
//  ContentView.swift
//  Cuisine
//
//  Created by Christian Ruiz Mendez on 4/24/25.
//

import SwiftUI

struct CuisineCategoryView: View {
   
    @StateObject var viewModel = AppViewModel()
    @EnvironmentObject var categories: Categories
    @State private var selectedCategory: String? = nil
    var body: some View {
        
        NavigationStack {
            List {
                ForEach(categories.categories, id: \.self) { category in
                   NavigationLink{
                       CuisineFoodView(category: category)
                   } label: {
                       CategoryRow(category: category)
                       
                   }
                   
               }
            }
            Spacer()
            .toolbar{
                ToolbarItem(placement: .principal){
                    Image("AppLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 32)
                }
            }
            
        }
        
    }
}

#Preview {
    CuisineCategoryView()
        .environmentObject(Categories())
}


