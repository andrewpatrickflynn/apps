import SwiftUI

@main
struct TinyCraftProjectBinApp: App {
    private let config = PortfolioAppConfig(
        title: "Tiny Craft Project Bin",
        shortDescription: "Track craft projects by bin, owner, material count, status, notes, and export a local CSV project list.",
        detailDescription: "Track craft projects by bin, owner, material count, status, notes, and export a local CSV project list.",
        category: "Lifestyle or Productivity",
        keywords: ["craft project list", "craft project bin", "school projects", "classroom projects", "craft supplies", "project materials", "art project tracker", "studio project list", "local project tracker"],
        accent: Color(hue: 0.033, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
