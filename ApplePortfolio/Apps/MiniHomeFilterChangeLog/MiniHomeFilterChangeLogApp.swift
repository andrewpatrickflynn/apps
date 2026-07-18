import SwiftUI

@main
struct MiniHomeFilterChangeLogApp: App {
    private let config = PortfolioAppConfig(
        title: "Mini Home Filter Change Log",
        shortDescription: "Track home filter sizes, locations, changed dates, next change dates, statuses, notes, and CSV export.",
        detailDescription: "Track home filter sizes, locations, changed dates, next change dates, statuses, notes, and CSV export.",
        category: "Productivity or Lifestyle",
        keywords: ["filter change log", "HVAC filter tracker", "home maintenance", "fridge filter", "water filter", "air filter size", "household maintenance", "filter schedule", "local home log"],
        accent: Color(hue: 0.594, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
