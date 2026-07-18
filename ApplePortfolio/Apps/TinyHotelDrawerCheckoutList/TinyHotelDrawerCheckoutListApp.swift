import SwiftUI

@main
struct TinyHotelDrawerCheckoutListApp: App {
    private let config = PortfolioAppConfig(
        title: "Tiny Hotel Drawer Checkout List",
        shortDescription: "Keep a simple local list of hotel checkout items by item, place, status, and notes.",
        detailDescription: "Keep a simple local list of hotel checkout items by item, place, status, and notes.",
        category: "Lifestyle or Productivity",
        keywords: ["hotel checkout list", "hotel drawer checklist", "travel checkout list", "hotel packing check", "leaving hotel checklist", "hotel room items", "local checkout list", "travel drawer check"],
        accent: Color(hue: 0.192, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
