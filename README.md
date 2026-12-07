# GoKiwi iOS Assignment

A SwiftUI product catalog that loads the first 20 products from [DummyJSON](https://dummyjson.com/docs/products). Tap a row to see the product’s category, price, and description.

## Run

- Open `GoKiwiAssignment.xcodeproj` in **Xcode 26** or later.
- Select the **GoKiwiAssignment** scheme and an **iOS 26** (or newer) iPhone simulator.
- Press **⌘R** to run and **⌘U** to test. No API key or third-party packages are required.
- The app uses the network for the live catalog; unit tests run without the API.

## How the code is organized

- `App/`: wires the live repository into the view model.
- `Features/ProductList/`: the list and detail views, observable list state, and the product repository interface and implementation.
- `Features/ProductList/DataModels/`: product and response models.
- `Networking/`: HTTP status handling and JSON decoding.
- `GoKiwiAssignmentTests/`: Swift Testing tests using a stub repository.

`ProductListView → ProductListViewModel → ProductRepository → ProductListAPI → HTTPClient`

The list uses the API’s product IDs as row keys without requiring `Identifiable`. The detail screen uses the product already returned in the list response, so opening it needs no second network call. A failed refresh keeps the last successful results and provides an inline retry. Initial failure shows a full-screen retry instead.

## What to try

1. Open the catalog, tap a product, and return to the list.
2. Pull to refresh. If refresh fails, existing products remain visible.
3. Run the tests for success, empty data, retry, cancellation, and refresh recovery.
