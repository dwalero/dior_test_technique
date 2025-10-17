//
//  SearchPlantUseCase.swift
//  dior_test_technique
//
//  Created by Damien Walerowicz on 17/10/2025.
//

import Foundation

protocol SearchPlantUseCase {
    func execute(query: String) async -> Result<[Plant], Error>
}

final class SearchPlantUseCaseImpl: SearchPlantUseCase {
    private let repository: PlantRepository

    init(repository: PlantRepository) {
        self.repository = repository
    }

    func execute(query: String) async -> Result<[Plant], Error> {
        await repository.searchPlants(query: query)
    }
}
