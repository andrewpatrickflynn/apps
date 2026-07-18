import SwiftUI

@main
struct TinySnackStashListApp: App {
    private let config = PortfolioAppConfig(
        title: "Tiny Snack Stash List",
        shortDescription: "Track snacks by location, person, quantity, status, notes, and export a local CSV stash list.",
        detailDescription: "Track snacks by location, person, quantity, status, notes, and export a local CSV stash list.",
        category: "Lifestyle or Productivity",
        keywords: ["snack list", "snack stash", "pantry snacks", "school snacks", "office snacks", "snack tracker", "lunch snacks", "household snack list", "local snack inventory"],
        accent: Color(hue: 0.153, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
