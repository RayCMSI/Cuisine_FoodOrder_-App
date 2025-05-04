//
//  DishRow.swift
//  Cuisine
//
//  Created by Christian Ruiz Mendez on 5/4/25.
//

import SwiftUI

struct DishRow: View {
    var dish: Dish
    var body: some View {
        HStack{
            Text("\(dish.title)")
            Spacer()
            AsyncImage(url: URL(string: "\(dish.thumbnail ?? "no image")")) { image in
                            image.resizable().scaledToFit().frame(width: 50.0, height: 50.0).clipShape(Circle())
                        } placeholder: {
                            ProgressView() // Show a loading indicator
                        }
        }
    }
}

#Preview {
    DishRow( dish: Dish(title: "Enchiladas", thumbnail: "https://serpapi.com/searches/6817db11cf887085419b37ac/images/073a53a1e4be28b1a1261dc8c8cbc420eb5baa6df82b7f5a845b68cdefbe70b67be016a5772f3402.jpeg"))
}
