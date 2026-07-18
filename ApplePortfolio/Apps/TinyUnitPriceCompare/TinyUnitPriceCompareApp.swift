import SwiftUI

@main
struct TinyUnitPriceCompareApp: App {
    private let config = PortfolioAppConfig(
        title: "Tiny Unit Price Compare",
        shortDescription: "Compare pack sizes and bulk buys by true unit price.",
        detailDescription: "Compare pack sizes and bulk buys by true unit price.",
        category: "Productivity",
        keywords: ["unit price calculator", "compare unit price", "bulk price calculator", "price comparison", "grocery unit price", "reseller calculator", "pack size comparison"],
        accent: Color(hue: 0.006, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
