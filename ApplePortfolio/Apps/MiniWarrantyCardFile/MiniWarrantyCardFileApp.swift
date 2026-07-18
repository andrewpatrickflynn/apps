import SwiftUI

@main
struct MiniWarrantyCardFileApp: App {
    private let config = PortfolioAppConfig(
        title: "Mini Warranty Card File",
        shortDescription: "Track product warranty dates, seller notes, status, and export a local warranty card file.",
        detailDescription: "Track product warranty dates, seller notes, status, and export a local warranty card file.",
        category: "Productivity or Lifestyle",
        keywords: ["warranty tracker", "warranty card", "product warranty", "receipt tracker", "warranty dates", "household inventory", "equipment warranty", "local warranty file", "product records", "warranty log"],
        accent: Color(hue: 0.008, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
