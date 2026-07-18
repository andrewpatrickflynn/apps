import SwiftUI

@main
struct SimpleHabitPunchcardApp: App {
    private let config = PortfolioAppConfig(
        title: "Simple Habit Punchcard",
        shortDescription: "Track tiny habits with a local punchcard, streaks, and CSV export.",
        detailDescription: "Simple Habit Punchcard gives you a quiet local grid for the habits you want to repeat. Add a habit, punch today, watch the week fill in, and export your progress when you need it.\n\nEverything runs locally. Simple Habit Punchcard does not upload habit data, require an account, or sync to a cloud service.",
        category: "Productivity",
        keywords: ["habit tracker", "punchcard", "streaks", "local habits", "productivity", "daily habits", "CSV export"],
        accent: Color(hue: 0.044, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
