//
//  ProductListAPI.swift
//  GoKiwiAssignment
//
//  Created by Swejan Kothamasu on 05/12/26.
//

import Foundation

struct ProductListAPI {
    private let client = HTTPClient()

    func fetchProducts() async throws -> [Product] {
        guard let url = URL(string: "https://dummyjson.com/products?limit=20&select=id,title,category") else {
            throw URLError(.badURL)
        }

        let request = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 15)
        let response = try await client.send(request, decoding: ProductListResponse.self)
        guard let products = response.products else {
            throw DecodingError.valueNotFound(
                [Product].self,
                .init(codingPath: [], debugDescription: "Missing products array.")
            )
        }

        return products
    }
}
