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
        Text(category).font(.headline)
    }
}

#Preview {
    CategoryRow(category: "Mexican")
}
