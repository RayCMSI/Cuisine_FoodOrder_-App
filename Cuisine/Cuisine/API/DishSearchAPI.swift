//
//  DishSearchAPI.swift
//  Cuisine
//
//  Created by Christian Ruiz Mendez on 5/4/25.
//

import Foundation


enum DishSearchAPIError: Error {
    case badUrl
    case invalidRequest
    case badResponse
    case badStatus
    case failedToDecodeResponse
}

func searchDish(term: String) async throws -> DishInfoResult  {
    let defaultResponse = DishInfoResult(results: [DishInfo(id: 0, title: "", image: "", imageType: "")])
    let apiKey = "7c14faa1274847ae9f9c522f7d518605"
    let encodedTerm = term.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? term
    let urlString = "https://api.spoonacular.com/recipes/complexSearch?query=\(term)&number=1&apiKey=\(apiKey)"
    do{
        guard let url = URL(string: urlString) else {
            throw DishSearchAPIError.badUrl
        }
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let response = response as? HTTPURLResponse else { throw DishSearchAPIError.badResponse }
        print("Request URL: \(urlString)")
        print("HTTP Status Code: \(response.statusCode)")
        guard response.statusCode >= 200 && response.statusCode < 300 else { throw DishSearchAPIError.badStatus }
        if let jsonObject = try? JSONSerialization.jsonObject(with: data, options: []),
           let prettyData = try? JSONSerialization.data(withJSONObject: jsonObject, options: .prettyPrinted),
           let prettyString = String(data: prettyData, encoding: .utf8) {
            print("📦 Pretty JSON Response:\n\(prettyString)")
        } else {
            print("❌ Failed to pretty-print JSON. Raw response:")
            print(String(data: data, encoding: .utf8) ?? "Unable to decode data as UTF-8 string")
        }
        do {
            let decoded = try JSONDecoder().decode(DishInfoResult.self, from: data)
            return decoded
        } catch {
            print("❌ Decoding error: \(error)")
        }
    } catch DishSearchAPIError.badUrl {
        print("There was an error creating the URL")
        return defaultResponse
    } catch DishSearchAPIError.badResponse {
        print("Did not get a valid response")
        return defaultResponse
    } catch DishSearchAPIError.badStatus {
        print("Did not get a 2xx status code from the response")
        return defaultResponse
    } catch DishSearchAPIError.failedToDecodeResponse {
        print("Failed to decode response into the given type")
        return defaultResponse
    } catch {
        print("An error occured downloading the data")
        return defaultResponse
    }
    
    return defaultResponse
}

func searchDescription(id: Int) async throws -> DishIngredients  {
    let defaultResponse = DishIngredients(ingredients: [Ingredients(image: "", name: "")])
    let apiKey = "7c14faa1274847ae9f9c522f7d518605"
    let urlString = "https://api.spoonacular.com/recipes/\(id)/ingredientWidget.json?apiKey=\(apiKey)"
    do{
        guard let url = URL(string: urlString) else {
            throw DishSearchAPIError.badUrl
        }
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let response = response as? HTTPURLResponse else { throw DishSearchAPIError.badResponse }
        print("Request URL: \(urlString)")
        print("HTTP Status Code: \(response.statusCode)")
        guard response.statusCode >= 200 && response.statusCode < 300 else { throw DishSearchAPIError.badStatus }
        if let jsonObject = try? JSONSerialization.jsonObject(with: data, options: []),
           let prettyData = try? JSONSerialization.data(withJSONObject: jsonObject, options: .prettyPrinted),
           let prettyString = String(data: prettyData, encoding: .utf8) {
            print("📦 Pretty JSON Response:\n\(prettyString)")
        } else {
            print("❌ Failed to pretty-print JSON. Raw response:")
            print(String(data: data, encoding: .utf8) ?? "Unable to decode data as UTF-8 string")
        }
        do {
            let decoded = try JSONDecoder().decode(DishIngredients.self, from: data)
            return decoded
        } catch {
            print("❌ Decoding error: \(error)")
        }
    } catch DishSearchAPIError.badUrl {
        print("There was an error creating the URL")
        return defaultResponse
    } catch DishSearchAPIError.badResponse {
        print("Did not get a valid response")
        return defaultResponse
    } catch DishSearchAPIError.badStatus {
        print("Did not get a 2xx status code from the response")
        return defaultResponse
    } catch DishSearchAPIError.failedToDecodeResponse {
        print("Failed to decode response into the given type")
        return defaultResponse
    } catch {
        print("An error occured downloading the data")
        return defaultResponse
    }
    
    return defaultResponse
}
