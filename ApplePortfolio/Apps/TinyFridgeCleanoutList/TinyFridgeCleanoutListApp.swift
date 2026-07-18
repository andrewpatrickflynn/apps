import SwiftUI

@main
struct TinyFridgeCleanoutListApp: App {
    private let config = PortfolioAppConfig(
        title: "Tiny Fridge Cleanout List",
        shortDescription: "Track fridge items, areas, added dates, use-by dates, statuses, notes, and export a local CSV cleanout list.",
        detailDescription: "Track fridge items, areas, added dates, use-by dates, statuses, notes, and export a local CSV cleanout list.",
        category: "Lifestyle or Productivity",
        keywords: ["fridge cleanout", "refrigerator inventory", "leftovers list", "food inventory", "meal prep list", "fridge tracker", "kitchen list", "reduce food waste", "local fridge list"],
        accent: Color(hue: 0.55, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
