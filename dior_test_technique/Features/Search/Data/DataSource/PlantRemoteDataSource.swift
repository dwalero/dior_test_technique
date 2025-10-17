//
//  PlantRemoteDataSource.swift
//  dior_test_technique
//
//  Created by Damien Walerowicz on 17/10/2025.
//

import Foundation

protocol PlantRemoteDataSource {
    func searchPlants(query: String, page: Int) async -> Result<PlantResponse, ApiError>
}

// https://trefle.io/api/v1/plants/search?token=usr-SERnFpxdLEhEBzVR-MEoRwr_Fo4WnwqU6LXEFmJ0fW8&q=fleur

final class PlantRemoteDataSourceImpl: PlantRemoteDataSource {
    private let apiClient: ApiClient
    private let baseURL = Constant.BASE_URL

    init(apiClient: ApiClient) {
        self.apiClient = apiClient
    }

    func searchPlants(query: String, page: Int = 1) async -> Result<PlantResponse, ApiError> {
        await apiClient.get(
            baseURL: baseURL,
            endpoint: "/api/v1/plants/search",
            params: ["q": query, "page": "\(page)", "token": Constant.API_KEY],
            responseType: PlantResponse.self
        )
    }
}
