import SwiftUI

@main
struct MiniPantryExpiryListApp: App {
    private let config = PortfolioAppConfig(
        title: "Mini Pantry Expiry List",
        shortDescription: "Track pantry expiry dates, locations, status, and export a local CSV list.",
        detailDescription: "Track pantry expiry dates, locations, status, and export a local CSV list.",
        category: "Lifestyle or Productivity",
        keywords: ["pantry expiry", "food expiry", "pantry list", "expiration dates", "household inventory", "kitchen inventory", "grocery tracker", "food waste", "local pantry", "expiry list"],
        accent: Color(hue: 0.128, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
