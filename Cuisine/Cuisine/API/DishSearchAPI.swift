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

func searchDish(term: String) async throws -> DishesResult  {
    let defaultResponse = DishesResult(answer_box: DishesResponse(type: "organic_result", expanded_list: []))
    let apiKey = "1403269c0ae70ec0b00623f74f7f2a19f334c81e6e970f535bb3ddd6d2ce182b"
    let encodedTerm = term.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? term
    let urlString = "https://serpapi.com/search.json?engine=google&q=list+of+popular+\(encodedTerm)+dishes&api_key=\(apiKey)"
    do{
        guard let url = URL(string: urlString) else {
            throw CategorySearchAPIError.badUrl
        }
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let response = response as? HTTPURLResponse else { throw CategorySearchAPIError.badResponse }
        guard response.statusCode >= 200 && response.statusCode < 300 else { throw CategorySearchAPIError.badStatus }
        if let jsonString = String(data: data, encoding: .utf8) {
            print("Raw JSON Response: \(jsonString)")
        }
        guard let decodedResponse = try? JSONDecoder().decode(DishesResult.self, from: data) else { throw CategorySearchAPIError.failedToDecodeResponse }
        return decodedResponse
    } catch CategorySearchAPIError.badUrl {
        print("There was an error creating the URL")
        return defaultResponse
    } catch CategorySearchAPIError.badResponse {
        print("Did not get a valid response")
        return defaultResponse
    } catch CategorySearchAPIError.badStatus {
        print("Did not get a 2xx status code from the response")
        return defaultResponse
    } catch CategorySearchAPIError.failedToDecodeResponse {
        print("Failed to decode response into the given type")
        return defaultResponse
    } catch {
        print("An error occured downloading the data")
        return defaultResponse
    }
    
}
