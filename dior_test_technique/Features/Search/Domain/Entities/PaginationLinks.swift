//
//  PaginationLinks.swift
//  dior_test_technique
//
//  Created by Damien Walerowicz on 17/10/2025.
//


struct PaginationLinks: Decodable {
    let selfLink: String?
    let first: String?
    let next: String?
    let last: String?
    
    enum CodingKeys: String, CodingKey {
        case selfLink = "self"
        case first
        case next
        case last
    }
}