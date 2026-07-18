import SwiftUI

@main
struct FocusWindowTimerApp: App {
    private let config = PortfolioAppConfig(
        title: "Focus Window Timer",
        shortDescription: "Protect focused work sessions and keep a local CSV history.",
        detailDescription: "Focus Window Timer gives you a simple local timer for deep work. Pick minutes, add a note, run the session, and export your focus history when you need it.\n\nEverything runs locally. Focus Window Timer does not upload session history, require an account, or sync to a cloud service.",
        category: "Productivity",
        keywords: ["focus timer", "productivity timer", "pomodoro", "work timer", "time log", "CSV export", "deep work"],
        accent: Color(hue: 0.353, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
