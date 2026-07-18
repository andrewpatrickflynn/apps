import SwiftUI

@main
struct QuickScopeCreepLogApp: App {
    private let config = PortfolioAppConfig(
        title: "Quick Scope Creep Log",
        shortDescription: "Log client change requests, estimate extra cost, and export a local scope history.",
        detailDescription: "Log client change requests, estimate extra cost, and export a local scope history.",
        category: "Business or Productivity",
        keywords: ["scope creep", "change request", "freelancer tool", "client changes", "project scope", "estimate hours", "change log", "agency tool", "consultant tool", "project margin"],
        accent: Color(hue: 0.806, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
