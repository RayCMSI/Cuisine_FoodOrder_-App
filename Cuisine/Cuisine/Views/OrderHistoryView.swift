//
//  OrderHistoryView.swift
//  Cuisine
//
//  Created by posin piyapitakwong on 4/5/2568 BE.
//

import SwiftUI

struct OrderHistoryView: View {
    var body: some View {
        List {
            Text("1x Double Cheeseburger")
            Text("2x Oreo Milkshake")
        }
        .navigationTitle("Order History")
    }
}

#Preview {
    OrderHistoryView()
}
