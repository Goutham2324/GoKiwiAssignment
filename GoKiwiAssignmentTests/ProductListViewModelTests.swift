import Foundation
import Testing
@testable import GoKiwiAssignment

@MainActor
struct ProductListViewModelTests {
    private let product = Product(
        id: 1, title: "Travel bag", category: "accessories", description: nil, price: nil
    )

    @Test func loadShowsProducts() async {
        let model = makeModel([.success([product])])

        await model.load()

        guard case .loaded(.items(let items)) = model.state else {
            Issue.record("Expected products")
            return
        }
        #expect(items.map(\.id) == [product.id])
        #expect(items.first?.title == product.title)
    }

    @Test func emptyResponseShowsEmptyState() async {
        let model = makeModel([.success([])])

        await model.load()

        guard case .loaded(.empty) = model.state else {
            Issue.record("Expected empty state")
            return
        }
    }

    @Test func failedLoadCanBeRetried() async {
        let model = makeModel([.failure(URLError(.notConnectedToInternet)), .success([product])])

        await model.load()
        guard case .failure(let message) = model.state else {
            Issue.record("Expected an initial failure")
            return
        }
        #expect(message == "Check your internet connection and try again.")

        await model.load(reload: true)
        guard case .loaded(.items(let items)) = model.state else {
            Issue.record("Expected products after retry")
            return
        }
        #expect(items.map(\.id) == [product.id])
    }

    @Test func cancelledRequestDoesNotShowAnError() async {
        let model = makeModel([.failure(URLError(.cancelled))])

        await model.load()

        guard case .idle = model.state else {
            Issue.record("Expected the view model to return to idle after cancellation")
            return
        }
    }

    @Test func refreshFailureKeepsRowsAndSuccessfulRetryClearsError() async {
        let replacement = Product(id: 2, title: "Backpack", category: nil, description: nil, price: nil)
        let model = makeModel([
            .success([product]), .failure(URLError(.timedOut)), .success([replacement])
        ])

        await model.load()
        await model.load(reload: true)

        guard case .loaded(.items(let cached)) = model.state else {
            Issue.record("Expected existing products to remain visible")
            return
        }
        #expect(cached.map(\.id) == [product.id])
        #expect(model.refreshError == "The request took too long. Try again.")

        await model.load(reload: true)
        guard case .loaded(.items(let updated)) = model.state else {
            Issue.record("Expected updated products")
            return
        }
        #expect(updated.map(\.id) == [replacement.id])
        #expect(model.refreshError == nil)
    }

    private func makeModel(_ results: [Result<[Product], URLError>]) -> ProductListViewModel {
        ProductListViewModel(repository: StubProductRepository(results: results))
    }
}

@MainActor
private final class StubProductRepository: ProductRepository {
    private var results: [Result<[Product], URLError>]

    init(results: [Result<[Product], URLError>]) {
        self.results = results
    }

    func fetchProducts() async throws -> [Product] {
        guard !results.isEmpty else {
            Issue.record("Unexpected fetch")
            throw URLError(.unknown)
        }
        return try results.removeFirst().get()
    }
}
