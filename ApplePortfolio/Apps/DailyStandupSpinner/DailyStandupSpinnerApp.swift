import SwiftUI

@main
struct DailyStandupSpinnerApp: App {
    private let config = PortfolioAppConfig(
        title: "Daily Standup Spinner",
        shortDescription: "Spin daily standup prompts, pick participants, and export a local meeting history.",
        detailDescription: "Spin daily standup prompts, pick participants, and export a local meeting history.",
        category: "Business, Productivity, or Education",
        keywords: ["standup", "daily standup", "team prompts", "meeting spinner", "scrum prompts", "remote team", "facilitator tool", "team check in", "meeting game", "agile"],
        accent: Color(hue: 0.953, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
