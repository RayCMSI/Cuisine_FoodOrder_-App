//
//  CuisineFoodView.swift
//  Cuisine
//
//  Created by Christian Ruiz Mendez on 4/25/25.
//

import SwiftUI

struct CuisineFoodView: View {
    var category: String
    @State var errorOccurred: Bool = false
    @State var loading: Bool = false
    @State var dishes: [Dish] = []
    var body: some View {
        NavigationStack{
            List{
                ForEach(dishes){ dish in
                    NavigationLink{
                        DishView(dish: dish)
                    } label: {
                        DishRow(dish: dish)
                    }
                }
}                                           
            .task{
                await loadData()
            }
            .navigationTitle("\(category) Dishes")
            .navigationDestination( for: Dish.self){ dish in
                DishView(dish: dish)
            }
        }
    }

    func loadData() async{
        errorOccurred = false
        loading = true
        
        do {
            let searchPage = try await searchCategory(term: category)
            dishes = searchPage.answer_box.expanded_list
            print("####API CALL SUCCESSFUL")
            print(dishes)
        } catch {
            errorOccurred = true
            

            debugPrint("Unexpected error: \(error)")
        }
        
        loading = false
        
    }
}


#Preview {
    CuisineFoodView(category: "Indian", dishes: [Dish(title: "Enchiladas", thumbnail: "https://serpapi.com/searches/6817db11cf887085419b37ac/images/073a53a1e4be28b1a1261dc8c8cbc420eb5baa6df82b7f5a845b68cdefbe70b67be016a5772f3402.jpeg"
)])
}
