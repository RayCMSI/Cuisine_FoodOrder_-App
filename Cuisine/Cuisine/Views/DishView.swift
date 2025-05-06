//
//  DishView.swift
//  Cuisine
//
//  Created by Christian Ruiz Mendez on 5/4/25.
//

import SwiftUI

struct DishView: View {
    var dish: Dish
    @State private var dishDescription: String?
    @State var errorOccurred: Bool = false
    @State var loading: Bool = false
    var body: some View {
        VStack{
            List{
                AsyncImage(url: URL(string: "\(dish.thumbnail ?? "no image")")) { image in
                    image.resizable().scaledToFit().frame(width: 200.0, height: 200.0)
                } placeholder: {
                    ProgressView() // Show a loading indicator
                }
            }
//            .task{
//                await loadData()
//            }
            .navigationTitle(dish.title)
        }
    }
    
//    func loadData() async{
//        errorOccurred = false
//        loading = true
//        
//        do {
//            let searchPage = try await searchDish(term: dish.title)
//            dishes = searchPage.answer_box.expanded_list
//            print("####API CALL SUCCESSFUL")
//            print(dishes)
//        } catch {
//            errorOccurred = true
//            
//            
//            debugPrint("Unexpected error: \(error)")
//        }
//        
//        loading = false
//        
//    }
}

#Preview {
    DishView( dish: Dish(title: "Enchiladas", thumbnail: "https://serpapi.com/searches/6817db11cf887085419b37ac/images/073a53a1e4be28b1a1261dc8c8cbc420eb5baa6df82b7f5a845b68cdefbe70b67be016a5772f3402.jpeg"))
}
