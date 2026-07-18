import SwiftUI

@main
struct TinyCostumeClosetCardsApp: App {
    private let config = PortfolioAppConfig(
        title: "Tiny Costume Closet Cards",
        shortDescription: "Keep a simple local list of costume closet cards by person, costume, event, storage spot, status, and notes.",
        detailDescription: "Keep a simple local list of costume closet cards by person, costume, event, storage spot, status, and notes.",
        category: "Lifestyle or Productivity",
        keywords: ["costume closet", "costume organizer", "halloween costume list", "school costume notes", "family costume tracker", "costume cards", "event costume list", "dress up closet"],
        accent: Color(hue: 0.692, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
