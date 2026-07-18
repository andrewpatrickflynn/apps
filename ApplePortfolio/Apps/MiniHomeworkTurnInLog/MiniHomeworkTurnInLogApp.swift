import SwiftUI

@main
struct MiniHomeworkTurnInLogApp: App {
    private let config = PortfolioAppConfig(
        title: "Mini Homework Turn-In Log",
        shortDescription: "Track homework assignments by person, class, due date, status, notes, and export a local CSV turn-in log.",
        detailDescription: "Track homework assignments by person, class, due date, status, notes, and export a local CSV turn-in log.",
        category: "Lifestyle or Productivity",
        keywords: ["homework tracker", "homework checklist", "assignment log", "turn in homework", "school assignments", "student checklist", "parent homework log", "local homework list"],
        accent: Color(hue: 0.892, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
