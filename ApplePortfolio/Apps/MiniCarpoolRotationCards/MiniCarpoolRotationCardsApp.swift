import SwiftUI

@main
struct MiniCarpoolRotationCardsApp: App {
    private let config = PortfolioAppConfig(
        title: "Mini Carpool Rotation Cards",
        shortDescription: "Keep a simple local list of carpool rotation cards by person, day, driver, route, status, and notes.",
        detailDescription: "Keep a simple local list of carpool rotation cards by person, day, driver, route, status, and notes.",
        category: "Lifestyle or Productivity",
        keywords: ["carpool rotation", "school carpool", "pickup rotation", "driver schedule", "family carpool", "local carpool list", "carpool cards", "parent driving rotation"],
        accent: Color(hue: 0.9, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
