import SwiftUI

@main
struct TinyEquipmentCheckoutApp: App {
    private let config = PortfolioAppConfig(
        title: "Tiny Equipment Checkout",
        shortDescription: "Track small equipment checkouts, due dates, status, and export a local CSV list.",
        detailDescription: "Track small equipment checkouts, due dates, status, and export a local CSV list.",
        category: "Business, Productivity, or Education",
        keywords: ["equipment checkout", "asset checkout", "classroom equipment", "office equipment", "loan tracker", "item checkout", "equipment log", "asset log", "due date tracker", "local inventory"],
        accent: Color(hue: 0.656, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
