import SwiftUI

@main
struct QuickRefundTrackerApp: App {
    private let config = PortfolioAppConfig(
        title: "Quick Refund Tracker",
        shortDescription: "Track refund requests, reasons, status, and totals locally with CSV export.",
        detailDescription: "Track refund requests, reasons, status, and totals locally with CSV export.",
        category: "Business or Productivity",
        keywords: ["refund tracker", "refund log", "ecommerce refunds", "order refund", "return tracker", "marketplace seller", "small shop admin", "refund status", "customer refund", "local business tool"],
        accent: Color(hue: 0.664, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
