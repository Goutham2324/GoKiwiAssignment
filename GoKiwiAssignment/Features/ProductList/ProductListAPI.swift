//
//  ProductListAPI.swift
//  GoKiwiAssignment
//
//  Created by Swejan Kothamasu on 05/12/26.
//

import Foundation

struct ProductListAPI: ProductRepository {
    private let client: HTTPClient

    init(client: HTTPClient = HTTPClient()) {
        self.client = client
    }

    func fetchProducts() async throws -> [Product] {
        var endpoint = URLComponents()
        endpoint.scheme = "https"
        endpoint.host = "dummyjson.com"
        endpoint.path = "/products"
        endpoint.queryItems = [
            URLQueryItem(name: "limit", value: "20"),
            URLQueryItem(name: "select", value: "id,title,category,description,price")
        ]
        guard let url = endpoint.url else { throw URLError(.badURL) }
        return try await client.send(URLRequest(url: url), decoding: ProductListResponse.self).products
    }
}
