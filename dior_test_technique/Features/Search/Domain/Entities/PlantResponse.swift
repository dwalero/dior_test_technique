//
//  PlantResponse.swift
//  dior_test_technique
//
//  Created by Damien Walerowicz on 17/10/2025.
//


struct PlantResponse: Decodable {
    let data: [Plant]
    let links: PaginationLinks
    let meta: Meta
}
