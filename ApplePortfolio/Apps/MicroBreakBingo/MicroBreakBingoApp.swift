import SwiftUI

@main
struct MicroBreakBingoApp: App {
    private let config = PortfolioAppConfig(
        title: "Micro Break Bingo",
        shortDescription: "Turn tiny screen breaks into a local bingo board with exportable break history.",
        detailDescription: "Turn tiny screen breaks into a local bingo board with exportable break history.",
        category: "Health & fitness, Productivity, or Family & kids",
        keywords: ["break timer", "bingo", "micro break", "wellness game", "desk break", "remote work", "screen break", "productivity game", "work break", "stretch reminder"],
        accent: Color(hue: 0.933, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
