//
//  PlantSearchViewModel.swift
//  dior_test_technique
//
//  Created by Damien Walerowicz on 17/10/2025.
//

import Combine
import Foundation

@MainActor
class PlantSearchViewModel: ObservableObject {
    @Published var plants: [Plant] = []
    @Published var errorMessage: String?
    @Published var isLoading = false
    @Published var canLoadMore = false

    private let searchPlantUseCase: SearchPlantUseCase
    private var currentQuery = ""
    private var currentPage = 1
    
    init(searchPlantUseCase: SearchPlantUseCase) {
        self.searchPlantUseCase = searchPlantUseCase
    }
    
    func search(query: String) async {
        guard !query.isEmpty else { return }
        
        self.isLoading = true
        defer { isLoading = false }
        
        self.currentQuery = query
        self.currentPage = 1
        self.plants.removeAll()
        
        let result = await searchPlantUseCase.execute(query: query)
        switch result {
        case .success(let plants):
            self.plants = plants
            self.errorMessage = plants.isEmpty ? "Aucun résultat trouvé" : nil
        case .failure(let error):
            self.errorMessage = error.localizedDescription
            self.plants = []
        }
    }
}
