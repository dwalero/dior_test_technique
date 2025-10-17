//
//  PlantRepository.swift
//  dior_test_technique
//
//  Created by Damien Walerowicz on 17/10/2025.
//

protocol PlantRepository {
    func searchPlants(query: String) async -> Result<[Plant], Error>
}

final class PlantRepositoryImpl: PlantRepository {
    private let remoteDataSource: PlantRemoteDataSource

    init(remoteDataSource: PlantRemoteDataSource) {
        self.remoteDataSource = remoteDataSource
    }

    func searchPlants(query: String) async -> Result<[Plant], Error> {
        let result = await remoteDataSource.searchPlants(query: query, page: 1)

        switch result {
        case .success(let response):
            return .success(response.data)
        case .failure(let error):
            return .failure(error)
        }
    }
}
