import SwiftUI

@main
struct MiniRetrospectiveCardsApp: App {
    private let config = PortfolioAppConfig(
        title: "Mini Retrospective Cards",
        shortDescription: "Draw retrospective prompt cards, save action items, and export a local action log.",
        detailDescription: "Draw retrospective prompt cards, save action items, and export a local action log.",
        category: "Business, Productivity, or Education",
        keywords: ["retrospective", "retro cards", "team retrospective", "agile retro", "meeting prompts", "facilitator tool", "action items", "team cards", "sprint retrospective", "meeting game"],
        accent: Color(hue: 0.336, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
