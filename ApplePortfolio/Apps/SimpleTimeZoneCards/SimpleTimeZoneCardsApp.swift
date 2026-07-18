import SwiftUI

@main
struct SimpleTimeZoneCardsApp: App {
    private let config = PortfolioAppConfig(
        title: "Simple Time Zone Cards",
        shortDescription: "Keep remote-team time zones visible with simple local cards.",
        detailDescription: "Keep remote-team time zones visible with simple local cards.",
        category: "Productivity",
        keywords: ["time zone cards", "time zone converter", "remote team time", "world clock", "work hours overlap", "UTC offset", "timezone planner"],
        accent: Color(hue: 0.639, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
