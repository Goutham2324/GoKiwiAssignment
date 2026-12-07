import SwiftUI

struct ProductDetailView: View {
    let product: Product

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 8) {
                    if let category = product.category, !category.isEmpty {
                        Text(category.replacingOccurrences(of: "-", with: " ").capitalized)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    Text(product.title)
                        .font(.largeTitle.bold())
                        .accessibilityAddTraits(.isHeader)

                    if let price = product.price {
                        Text(price, format: .currency(code: "USD"))
                            .font(.title2.weight(.semibold))
                    }
                }

                Divider()

                VStack(alignment: .leading, spacing: 8) {
                    Text("About this product")
                        .font(.headline)
                        .accessibilityAddTraits(.isHeader)
                    if let description = product.description, !description.isEmpty {
                        Text(description)
                    } else {
                        Text("No description available.")
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
        }
        .navigationTitle("Product Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}
