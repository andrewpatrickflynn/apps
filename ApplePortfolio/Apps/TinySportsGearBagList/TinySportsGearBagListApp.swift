import SwiftUI

@main
struct TinySportsGearBagListApp: App {
    private let config = PortfolioAppConfig(
        title: "Tiny Sports Gear Bag List",
        shortDescription: "Track sport gear by item, person, sport, bag section, status, notes, and export a local CSV list.",
        detailDescription: "Track sport gear by item, person, sport, bag section, status, notes, and export a local CSV list.",
        category: "Lifestyle or Productivity",
        keywords: ["sports gear list", "sport bag checklist", "soccer bag", "swim bag", "packing checklist", "kids sports gear", "team gear list", "local gear checklist"],
        accent: Color(hue: 0.006, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
