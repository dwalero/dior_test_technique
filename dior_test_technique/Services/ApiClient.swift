//
//  ApiClient.swift
//  dior_test_technique
//
//  Created by Damien Walerowicz on 17/10/2025.
//

import Foundation

enum ApiError: Error {
    case invalidURL
    case badResponse(Int)
    case noData
    case decodingError
    case networkError(Error)
}

class ApiClient {
    func get<T: Decodable>(
        baseURL: String,
        endpoint: String,
        params: [String: String] = [:],
        responseType: T.Type
    ) async -> Result<T, ApiError> {
        // Construire l’URL
        var components = URLComponents(string: baseURL + endpoint)
        components?.queryItems = params.map { URLQueryItem(name: $0.key, value: $0.value) }
            
        guard let url = components?.url else {
            return .failure(.invalidURL)
        }
            
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
            
        // Appel réseau
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
                
            guard let httpResponse = response as? HTTPURLResponse else {
                return .failure(.badResponse(-1))
            }
                
            guard (200 ... 299).contains(httpResponse.statusCode) else {
                return .failure(.badResponse(httpResponse.statusCode))
            }
                
            guard !data.isEmpty else {
                return .failure(.noData)
            }
                
            // Décodage
            do {
                let decoded = try JSONDecoder().decode(T.self, from: data)
                return .success(decoded)
            } catch {
                return .failure(.decodingError)
            }
                
        } catch {
            return .failure(.networkError(error))
        }
    }
}
