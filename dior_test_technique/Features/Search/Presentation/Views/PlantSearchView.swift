//
//  PlantSearchView.swift
//  dior_test_technique
//
//  Created by Damien Walerowicz on 17/10/2025.
//

import SwiftUI

struct PlantSearchView: View {
    @StateObject private var viewModel: PlantSearchViewModel
    
    init(viewModel: PlantSearchViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    @State private var query = ""
    
    var body: some View {
        NavigationView {
            VStack {
                TextField("Rechercher une plante...", text: $query)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()
                
                Button("Rechercher") {
                    Task { await viewModel.search(query: query) }
                }
                .buttonStyle(.borderedProminent)
                .disabled(viewModel.isLoading || query.isEmpty)
                
                if viewModel.isLoading {
                    ProgressView("Chargement...")
                } else if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.gray)
                        .padding()
                } else {
                    List(viewModel.plants) { plant in
                        PlantRowView(plant: plant)
                    }
                }
                Spacer()
            }
            .navigationTitle("🌿 Recherche Plantes")
        }
    }
}
