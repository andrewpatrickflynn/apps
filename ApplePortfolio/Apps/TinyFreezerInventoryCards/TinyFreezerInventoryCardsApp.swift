import SwiftUI

@main
struct TinyFreezerInventoryCardsApp: App {
    private let config = PortfolioAppConfig(
        title: "Tiny Freezer Inventory Cards",
        shortDescription: "Track freezer items, zones, quantities, frozen dates, use-by dates, statuses, notes, and export a local CSV inventory.",
        detailDescription: "Track freezer items, zones, quantities, frozen dates, use-by dates, statuses, notes, and export a local CSV inventory.",
        category: "Lifestyle or Productivity",
        keywords: ["freezer inventory", "freezer list", "frozen food tracker", "meal prep inventory", "bulk food list", "chest freezer", "freezer organizer", "local freezer tracker"],
        accent: Color(hue: 0.433, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
