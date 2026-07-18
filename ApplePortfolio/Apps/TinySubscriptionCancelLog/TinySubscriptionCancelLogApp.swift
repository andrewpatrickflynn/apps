import SwiftUI

@main
struct TinySubscriptionCancelLogApp: App {
    private let config = PortfolioAppConfig(
        title: "Tiny Subscription Cancel Log",
        shortDescription: "Record subscription cancellations, confirmation details, renewal risk, and export a local proof log.",
        detailDescription: "Record subscription cancellations, confirmation details, renewal risk, and export a local proof log.",
        category: "Productivity or Personal finance",
        keywords: ["subscription cancel", "cancellation log", "subscription tracker", "trial cancellation", "renewal tracker", "cancel proof", "subscription proof", "local finance", "personal admin", "subscription list"],
        accent: Color(hue: 0.686, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
