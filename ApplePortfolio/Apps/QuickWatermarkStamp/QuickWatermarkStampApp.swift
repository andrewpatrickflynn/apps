import SwiftUI

@main
struct QuickWatermarkStampApp: App {
    private let config = PortfolioAppConfig(
        title: "Quick Watermark Stamp",
        shortDescription: "Add text watermarks to batches of images locally before publishing or sharing.",
        detailDescription: "Add text watermarks to batches of images locally before publishing or sharing.",
        category: "Productivity",
        keywords: ["watermark images", "batch watermark", "image watermark", "photo watermark", "text watermark", "creator watermark", "local image tool"],
        accent: Color(hue: 0.078, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
