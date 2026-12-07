//
//  Product.swift
//  GoKiwiAssignment
//
//  Created by Swejan Kothamasu on 05/12/26.
//

struct Product: Decodable {
    let id: Int
    let title: String
    let category: String?
    let description: String?
    let price: Double?
}
