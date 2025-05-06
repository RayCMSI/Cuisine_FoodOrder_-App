//
//  SwiftUIView.swift
//  Cuisine
//
//  Created by Rojé C. on 4/29/25.
//

import SwiftUI

struct Button_Func: View {
    var title: String
    var isSelected: Bool
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(.title3, design: .rounded, weight: isSelected ? . semibold: .bold))
                .foregroundStyle(isSelected ? .white : .black)
                .padding(.vertical, 15)
                .padding(.horizontal, isSelected ? 24 : 18)
                .background(isSelected ? AnyView(RoundedRectangle(cornerRadius: 15).fill(.green)):
                                AnyView(RoundedRectangle(cornerRadius: 15).fill(.brown))
                )
        }
    }
}
