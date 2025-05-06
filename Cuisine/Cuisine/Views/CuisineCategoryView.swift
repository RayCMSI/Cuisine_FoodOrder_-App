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
        
        List {
                   NavigationSplitView{
                       
                       ForEach(categories.categories, id: \.self) { category in
                           NavigationLink{
                               CuisineFoodView(category: category)
                           } label: {
                               CategoryRow(category: category)
                               
                           }
                           
                       }
                   } detail: {
                       Text("Select a Category")
                   }
               }
               .navigationTitle("Cuisine")
        
    }
}

#Preview {
    CuisineCategoryView()
        .environmentObject(Categories())
}


