import SwiftUI

struct ProductListView: View {
    @State private var viewModel = ProductListViewModel()
    @State private var loadAttempt = 0

    var body: some View {
        NavigationStack {
            Group {
                switch viewModel.state {
                case .idle, .loading:
                    ProgressView("Loading products…")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)

                case .loaded(.empty):
                    ContentUnavailableView {
                        Label("No products", systemImage: "shippingbox")
                    } actions: {
                        Button("Reload") {
                            loadAttempt += 1
                        }
                        .buttonStyle(.borderedProminent)
                    }

                case .loaded(.items(let products)):
                    List(products.indices, id: \.self) { index in
                        let product = products[index]
                        VStack(alignment: .leading) {
                            Text(product.title ?? "Untitled product")
                                .font(.headline)
                            if let category = product.category {
                                Text(category)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                    .refreshable {
                        await viewModel.load(reload: true)
                    }

                case .failure(let message):
                    ContentUnavailableView {
                        Label("Couldn’t load products", systemImage: "exclamationmark.circle")
                    } description: {
                        Text(message)
                    } actions: {
                        Button {
                            loadAttempt += 1
                        } label: {
                            Text("Retry")
                                .font(.subheadline)
                        }
                        .buttonStyle(.borderedProminent)
                    }
                }
            }
            .navigationTitle("Products")
        }
        .task(id: loadAttempt) {
            await viewModel.load(reload: loadAttempt > 0)
        }
    }
}
