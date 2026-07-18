import SwiftUI

@main
struct TinyPartySupplyLeftoversApp: App {
    private let config = PortfolioAppConfig(
        title: "Tiny Party Supply Leftovers",
        shortDescription: "Keep a simple local list of leftover party supplies by supply, quantity, event, storage spot, status, and notes.",
        detailDescription: "Keep a simple local list of leftover party supplies by supply, quantity, event, storage spot, status, and notes.",
        category: "Lifestyle or Productivity",
        keywords: ["party supply leftovers", "leftover party supplies", "party supply organizer", "event leftovers list", "birthday party supplies", "supply storage notes", "local party inventory", "party cleanup list"],
        accent: Color(hue: 0.664, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
