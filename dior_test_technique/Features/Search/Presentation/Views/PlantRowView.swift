//
//  PlantRowView.swift
//  dior_test_technique
//
//  Created by Damien Walerowicz on 17/10/2025.
//

import SwiftUI

struct PlantRowView: View {
    let plant: Plant

    var body: some View {
        HStack {
            AsyncImage(url: URL(string: plant.imageUrl ?? "")) { image in
                image.resizable().scaledToFill()
            } placeholder: {
                Color.gray.opacity(0.3)
            }
            .frame(width: 60, height: 60)
            .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading) {
                Text("Nom scitéfique : \(plant.scientificName)")
                Text("Nom commun : \(plant.commonName ?? "inconnu")")
                    .font(.headline)
                Text(plant.scientificName)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
    }
}
