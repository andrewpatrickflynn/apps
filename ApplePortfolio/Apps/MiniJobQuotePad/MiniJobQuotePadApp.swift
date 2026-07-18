import SwiftUI

@main
struct MiniJobQuotePadApp: App {
    private let config = PortfolioAppConfig(
        title: "Mini Job Quote Pad",
        shortDescription: "Build quick service-job quotes, check margin, and export a local CSV summary.",
        detailDescription: "Build quick service-job quotes, check margin, and export a local CSV summary.",
        category: "Business",
        keywords: ["quote pad", "job quote", "estimate maker", "service quote", "contractor quote", "margin calculator", "freelancer quote", "local quote tool", "small business estimate", "quote CSV"],
        accent: Color(hue: 0.192, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
