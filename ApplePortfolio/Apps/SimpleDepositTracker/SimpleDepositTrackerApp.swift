import SwiftUI

@main
struct SimpleDepositTrackerApp: App {
    private let config = PortfolioAppConfig(
        title: "Simple Deposit Tracker",
        shortDescription: "Track expected and received deposits locally, with cashflow totals and CSV export.",
        detailDescription: "Track expected and received deposits locally, with cashflow totals and CSV export.",
        category: "Business or Productivity",
        keywords: ["deposit tracker", "cashflow tracker", "expected deposits", "payment tracker", "small business cashflow", "freelancer payments", "payout tracker", "received payments", "local finance", "deposit log"],
        accent: Color(hue: 0.683, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
