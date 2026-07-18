import SwiftUI

@main
struct MiniArtSupplyBoxApp: App {
    private let config = PortfolioAppConfig(
        title: "Mini Art Supply Box",
        shortDescription: "Track art supplies by location, person, quantity, status, notes, and export a local CSV box list.",
        detailDescription: "Track art supplies by location, person, quantity, status, notes, and export a local CSV box list.",
        category: "Lifestyle or Productivity",
        keywords: ["art supply list", "art supply box", "school supplies", "classroom supplies", "craft supplies", "marker list", "paint supplies", "studio inventory", "local supply tracker"],
        accent: Color(hue: 0.261, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
