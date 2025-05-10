//
//  Dishes.swift
//  Cuisine
//
//  Created by Christian Ruiz Mendez on 4/29/25.
//

import Foundation
import SwiftUI
// "Popular \(*Cuisine Here*) Dishes call to Serp API
// https://serpapi.com/search.json?engine=google&api_key=1403269c0ae70ec0b00623f74f7f2a19f334c81e6e970f535bb3ddd6d2ce182b&q=popular%\(cuisine)%dishes

struct DishesResult: Codable {
    let answer_box: DishesResponse

}

struct DishesResponse: Codable {
    let type: String
    let expanded_list: [Dish]
}

struct Dish: Codable, Identifiable, Hashable{
    var id: UUID = UUID()
    var title: String
    var thumbnail: String?
    
    private enum CodingKeys: String, CodingKey {
        case title
        case thumbnail
    }
}


// ======================================================

struct DishInfo: Hashable, Codable, Identifiable {
    var id: Int // use id to search for ingredients
    var title: String
    var image: String
    var imageType: String
    
    private enum CodingKeys: String, CodingKey {
        case id
        case title
        case image
        case imageType
    }
    
}

struct DishInfoResult: Codable {
    let results: [DishInfo]
}

//======================================================

struct Ingredients: Hashable, Codable, Identifiable {
    var id: UUID = UUID()
    var image: String
    var name: String
    
    private enum CodingKeys: String, CodingKey {
        case image
        case name
    }
}
// https://api.spoonacular.com/recipes/{id}/ingredientWidget.json

struct DishIngredients: Hashable, Codable {
    var ingredients: [Ingredients]
}
