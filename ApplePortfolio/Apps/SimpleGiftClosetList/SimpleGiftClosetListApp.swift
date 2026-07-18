import SwiftUI

@main
struct SimpleGiftClosetListApp: App {
    private let config = PortfolioAppConfig(
        title: "Simple Gift Closet List",
        shortDescription: "Track gifts, recipients, occasions, hiding places, status, and export a local CSV list.",
        detailDescription: "Track gifts, recipients, occasions, hiding places, status, and export a local CSV list.",
        category: "Lifestyle or Productivity",
        keywords: ["gift list", "gift closet", "holiday gifts", "birthday gifts", "gift tracker", "present list", "hiding place", "gift organizer", "household list", "gift inventory"],
        accent: Color(hue: 0.717, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
