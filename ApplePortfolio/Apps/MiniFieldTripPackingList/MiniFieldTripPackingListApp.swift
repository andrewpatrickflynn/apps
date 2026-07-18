import SwiftUI

@main
struct MiniFieldTripPackingListApp: App {
    private let config = PortfolioAppConfig(
        title: "Mini Field Trip Packing List",
        shortDescription: "Track field-trip packing items by person, trip/event, bag section, status, notes, and export a local CSV list.",
        detailDescription: "Track field-trip packing items by person, trip/event, bag section, status, notes, and export a local CSV list.",
        category: "Lifestyle or Productivity",
        keywords: ["field trip packing", "trip checklist", "school trip list", "packing checklist", "parent checklist", "kids trip bag", "local packing list", "field trip items"],
        accent: Color(hue: 0.286, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
