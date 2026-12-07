import SwiftUI

@main
struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ProductListView(repository: ProductListAPI())
        }
    }
}
