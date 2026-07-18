import SwiftUI

@main
struct TinyPracticeScheduleCardsApp: App {
    private let config = PortfolioAppConfig(
        title: "Tiny Practice Schedule Cards",
        shortDescription: "Keep a simple local list of practice cards by activity, person, day, time block, status, and notes.",
        detailDescription: "Keep a simple local list of practice cards by activity, person, day, time block, status, and notes.",
        category: "Lifestyle or Productivity",
        keywords: ["practice schedule", "practice cards", "kids practice planner", "music practice schedule", "sports practice list", "family practice tracker", "local practice notes", "activity schedule cards"],
        accent: Color(hue: 0.019, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
