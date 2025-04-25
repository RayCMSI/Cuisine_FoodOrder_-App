//
//  Cuisine.swift
//  Cuisine
//
//  Created by Christian Ruiz Mendez on 4/25/25.
//

import Foundation
import SwiftUI

struct Cuisine: Hashable, Codable, Identifiable {
    var id: String
    var description: String
    var name: String
    var ingredients: String
    var photos: [String]
}
