//
//  CategoryRow.swift
//  Cuisine
//
//  Created by Christian Ruiz Mendez on 4/25/25.
//

import SwiftUI

struct CategoryRow: View {
    var category: String
    var body: some View {
        HStack{
            Text(category).font(.headline)
        }
        .frame(maxWidth: 200, maxHeight: 50)
    }
}

#Preview {
    CategoryRow(category: "Mexican")
}
