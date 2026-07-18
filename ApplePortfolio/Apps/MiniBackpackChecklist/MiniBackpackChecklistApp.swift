import SwiftUI

@main
struct MiniBackpackChecklistApp: App {
    private let config = PortfolioAppConfig(
        title: "Mini Backpack Checklist",
        shortDescription: "Track backpack items by person, day, bag section, status, notes, and export a local CSV checklist.",
        detailDescription: "Track backpack items by person, day, bag section, status, notes, and export a local CSV checklist.",
        category: "Lifestyle or Productivity",
        keywords: ["backpack checklist", "school bag list", "packing checklist", "school routine", "kids checklist", "bag checklist", "local checklist", "morning routine"],
        accent: Color(hue: 0.019, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
