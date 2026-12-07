//
//  ProductListViewModel.swift
//  GoKiwiAssignment
//
//  Created by Swejan Kothamasu on 05/12/26.
//

import Foundation
import Observation

@Observable
@MainActor
final class ProductListViewModel {
    private(set) var state: ListViewState<Product>
    private(set) var refreshError: String?
    private let repository: any ProductRepository
    private var isRequestInProgress = false

    init(state: ListViewState<Product> = .idle, repository: any ProductRepository) {
        self.state = state
        self.repository = repository
    }

    func load(reload: Bool = false) async {
        guard !isRequestInProgress else { return }

        switch state {
        case .loading:
            return
        case .loaded where !reload:
            return
        case .loaded(.empty), .idle, .failure:
            state = .loading
        case .loaded:
            break
        }

        isRequestInProgress = true
        defer { isRequestInProgress = false }

        do {
            let products = try await repository.fetchProducts()
            try Task.checkCancellation()

            refreshError = nil
            state = .loaded(products.isEmpty ? .empty : .items(products))
        } catch {
            if Task.isCancelled || error is CancellationError || (error as? URLError)?.code == .cancelled {
                if case .loading = state {
                    state = .idle
                }
                return
            }

            let message = failureMessage(for: error)
            if case .loaded(.items) = state {
                refreshError = message
            } else {
                state = .failure(message: message)
            }
        }
    }

    private func failureMessage(for error: Error) -> String {
        switch error {
        case let error as URLError where error.code == .notConnectedToInternet:
            return "Check your internet connection and try again."
        case let error as URLError where error.code == .timedOut:
            return "The request took too long. Try again."
        case is DecodingError:
            return "The product data couldn’t be read. Try again later."
        default:
            return "Couldn’t load products. Try again."
        }
    }
}
