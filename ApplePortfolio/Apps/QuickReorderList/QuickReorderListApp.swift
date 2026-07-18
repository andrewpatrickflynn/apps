import SwiftUI

@main
struct QuickReorderListApp: App {
    private let config = PortfolioAppConfig(
        title: "Quick Reorder List",
        shortDescription: "Track recurring reorder items, vendors, next-order dates, and export a local CSV list.",
        detailDescription: "Track recurring reorder items, vendors, next-order dates, and export a local CSV list.",
        category: "Productivity or Business",
        keywords: ["reorder list", "supply tracker", "office supplies", "household inventory", "reorder tracker", "vendor list", "recurring supplies", "shopping checklist", "stock reminder", "local inventory"],
        accent: Color(hue: 0.744, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
