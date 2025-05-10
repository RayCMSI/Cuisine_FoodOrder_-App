//
//  DishView.swift
//  Cuisine
//
//  Created by Christian Ruiz Mendez on 5/4/25.
//

import SwiftUI

struct DishView: View {
    var dish: Dish
    @State var ingredients: [Ingredients] = []
    @State var errorOccurred: Bool = false
    @State var loading: Bool = false
    var body: some View {
        VStack{
                HStack {
                    VStack {
                        Text(dish.title).font(.headline)
                        Button(action: {
                            print("\(dish.title)")
                        }){
                            HStack{
                                Image( systemName: "cart" )
                                Text("Place in Cart").font(.caption)
                            }
                            .foregroundColor(.white)
                            .padding()
                            .background(Color.red)
                            .cornerRadius(10)
                        
                        }
                    }
                    Spacer()
                    AsyncImage(url: URL(string: "\(dish.thumbnail ?? "no image")")) { image in
                        image.resizable().frame(width: 150.0, height: 150.0).clipShape(Circle()).overlay(Circle().stroke(Color.red, lineWidth: 5))
                    } placeholder: {
                        ProgressView() // Show a loading indicator
                    }
                    
                }.padding(30)
            
            VStack{
                HStack {
                    Image("RedBowl").resizable().frame(width: 100.0, height: 100.0)
                    Text("Ingredients:").bold(true)
                    Spacer()
                }
                List{
                    ForEach(ingredients){ ingredient in
                        HStack {
                            Image(systemName: "circle.fill").resizable().frame(width: 5.0, height: 5.0)
                            Text(ingredient.name)
                        }
                        
                    }
                }
            }

            }
            .task{
                await loadData()
            }
        }

    
    func loadData() async{
        errorOccurred = false
        loading = true
        
        do {
            let searchPage = try await searchDish(term: dish.title)
            let dishID = searchPage.results[0].id
            print( "$$$$$$$$ FOOD ID $$$$$$$$\(dishID)")
            let descriptionPage = try await searchDescription(id: dishID)
            ingredients = descriptionPage.ingredients
            
            print("####API CALL SUCCESSFUL")
        } catch {
            errorOccurred = true
            debugPrint("Unexpected error: \(error)")
        }
        
        loading = false
        
    }
}


#Preview {
    DishView( dish: Dish(title: "Enchiladas", thumbnail: "https://serpapi.com/searches/6817db11cf887085419b37ac/images/073a53a1e4be28b1a1261dc8c8cbc420eb5baa6df82b7f5a845b68cdefbe70b67be016a5772f3402.jpeg"), ingredients: [Ingredients(image: "flour-tortilla.jpg", name: "tortillas", )])
}
