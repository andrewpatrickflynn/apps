import SwiftUI

@main
struct TinyAllowanceIouCardsApp: App {
    private let config = PortfolioAppConfig(
        title: "Tiny Allowance IOU Cards",
        shortDescription: "Keep a simple local list of allowance IOU cards by person, item, amount, date, status, and notes.",
        detailDescription: "Keep a simple local list of allowance IOU cards by person, item, amount, date, status, and notes.",
        category: "Lifestyle or Productivity",
        keywords: ["allowance IOU", "kids allowance tracker", "family IOU list", "chore money notes", "allowance cards", "local allowance list", "household IOU cards", "pocket money notes"],
        accent: Color(hue: 0.211, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
