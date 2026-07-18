import SwiftUI

@main
struct PocketPomodoroBoardApp: App {
    private let config = PortfolioAppConfig(
        title: "Pocket Pomodoro Board",
        shortDescription: "Use a simple Pomodoro timer and fill a tiny progress board as you finish focus sessions.",
        detailDescription: "Use a simple Pomodoro timer and fill a tiny progress board as you finish focus sessions.",
        category: "Productivity",
        keywords: ["pomodoro timer", "focus timer", "productivity board", "study timer", "work timer", "focus streak", "pomodoro board"],
        accent: Color(hue: 0.869, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
