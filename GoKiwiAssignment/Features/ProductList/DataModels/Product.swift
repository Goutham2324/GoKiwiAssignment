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
	

	init(id: Int, title: String, category: String? = nil, description: String? = nil, price: Double? = nil) {
		self.id = id
		self.title = title
		self.category = category
		self.description = description
		self.price = price
	}
}
