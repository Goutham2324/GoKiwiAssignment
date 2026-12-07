import SwiftUI

struct ProductListView: View {
    @State private var viewModel: ProductListViewModel
    @State private var loadAttempt = 0

    init(repository: any ProductRepository) {
        _viewModel = State(initialValue: ProductListViewModel(repository: repository))
    }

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
                    List {
                        if let message = viewModel.refreshError {
                            VStack(alignment: .leading, spacing: 8) {
                                Text(message)
                                    .foregroundStyle(.secondary)
                                Button("Retry refresh") { loadAttempt += 1 }
                            }
                        }

                        ForEach(products, id: \.id) { product in
                            NavigationLink {
                                ProductDetailView(product: product)
                            } label: {
                                VStack(alignment: .leading) {
                                    Text(product.title)
                                        .font(.headline)
                                    if let category = product.category {
                                        Text(category)
                                            .font(.subheadline)
                                            .foregroundStyle(.secondary)
                                    }
                                }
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
