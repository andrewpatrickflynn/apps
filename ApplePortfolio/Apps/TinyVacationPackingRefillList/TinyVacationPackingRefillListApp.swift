import SwiftUI

@main
struct TinyVacationPackingRefillListApp: App {
    private let config = PortfolioAppConfig(
        title: "Tiny Vacation Packing Refill List",
        shortDescription: "Keep a simple local list of vacation packing refill items by item, quantity, bag, status, and notes.",
        detailDescription: "Keep a simple local list of vacation packing refill items by item, quantity, bag, status, and notes.",
        category: "Lifestyle or Productivity",
        keywords: ["vacation packing refill", "travel packing list", "packing refill list", "suitcase refill list", "toiletry refill list", "trip packing notes", "local packing list", "vacation bag checklist"],
        accent: Color(hue: 0.994, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
