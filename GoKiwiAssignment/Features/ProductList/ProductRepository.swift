//
//  ProductRepository 2.swift
//  GoKiwiAssignment
//
//  Created by Swejan Kothamasu on 08/12/26.
//


@MainActor
protocol ProductRepository {
    func fetchProducts() async throws -> [Product]
}
