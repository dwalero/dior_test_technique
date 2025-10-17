//
//  PlantSearchRootView.swift
//  dior_test_technique
//
//  Created by Damien Walerowicz on 17/10/2025.
//
import SwiftUI

struct PlantSearchRootView: View {
    var body: some View {
        let apiClient = ApiClient()
        let dataSource = PlantRemoteDataSourceImpl(apiClient: apiClient)
        let repository = PlantRepositoryImpl(remoteDataSource: dataSource)
        let useCase = SearchPlantUseCaseImpl(repository: repository)
        let viewModel = PlantSearchViewModel(searchPlantUseCase: useCase)

        PlantSearchView(viewModel: viewModel)
    }
}
