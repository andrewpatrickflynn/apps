import SwiftUI

@main
struct TinyDecisionSpinnerApp: App {
    private let config = PortfolioAppConfig(
        title: "Tiny Decision Spinner",
        shortDescription: "Make small decisions with a local weighted spinner and exportable spin history.",
        detailDescription: "Make small decisions with a local weighted spinner and exportable spin history.",
        category: "Productivity or Entertainment",
        keywords: ["decision spinner", "choice wheel", "random picker", "weighted spinner", "classroom spinner", "team picker", "family game", "local randomizer", "spin wheel", "decision maker"],
        accent: Color(hue: 0.503, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
