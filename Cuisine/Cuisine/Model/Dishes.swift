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



struct Ingredients: Hashable, Codable, Identifiable {
    var id: UUID = UUID()
    var image: String
    var name: String
}
// https://api.spoonacular.com/recipes/{id}/ingredientWidget.json

struct DishIngredients: Hashable, Codable, Identifiable {
    var id: UUID = UUID()
    var ingredients: [Ingredients]
}
struct DishInfo: Hashable, Codable, Identifiable {
    var id: String // use id to search for ingredients
    var title: String
    var image: String
    
}

struct MenuItem: Hashable, Codable {
    var menuItems: [DishInfo]
}
