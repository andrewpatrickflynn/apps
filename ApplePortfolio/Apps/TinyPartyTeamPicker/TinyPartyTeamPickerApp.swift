import SwiftUI

@main
struct TinyPartyTeamPickerApp: App {
    private let config = PortfolioAppConfig(
        title: "Tiny Party Team Picker",
        shortDescription: "Make random party teams, keep local team history, and export teams to CSV.",
        detailDescription: "Make random party teams, keep local team history, and export teams to CSV.",
        category: "Entertainment, Lifestyle, or Productivity",
        keywords: ["team picker", "random teams", "party teams", "game night", "group maker", "player teams", "event teams", "team randomizer", "youth group games", "party game"],
        accent: Color(hue: 0.125, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
