import SwiftUI

@main
struct MiniMileageLogApp: App {
    private let config = PortfolioAppConfig(
        title: "Mini Mileage Log",
        shortDescription: "Track business miles locally and export clean CSV records.",
        detailDescription: "Track business miles locally and export clean CSV records.",
        category: "Productivity",
        keywords: ["mileage log", "mileage tracker", "business miles", "contractor mileage", "mileage CSV", "trip log", "reimbursement calculator"],
        accent: Color(hue: 0.875, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
