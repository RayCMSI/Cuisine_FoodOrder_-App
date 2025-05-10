//
//  Categories.swift
//  Cuisine
//
//  Created by Christian Ruiz Mendez on 4/29/25.
//

import Foundation
import SwiftUI


class Categories: ObservableObject {
    @Published var categories: [String] = [" American", "Indian", "Mexican", "Korean", "Japanese", "Chinese", "Greek", "Thai", "Italian", "Middle Eastern"]
    
    
}
