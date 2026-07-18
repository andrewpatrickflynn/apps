import SwiftUI

@main
struct ScreenshotBinderApp: App {
    private let config = PortfolioAppConfig(
        title: "Screenshot Binder",
        shortDescription: "Combine screenshots into one clean contact sheet without uploading them.",
        detailDescription: "Screenshot Binder helps you collect screenshots, arrange them in order, choose a compact layout, and export one clean PNG contact sheet.\n\nUse Screenshot Binder to:\n\n- Package support screenshots into one handoff image.\n- Prepare visual QA evidence for tickets.\n- Collect design review screenshots without opening a heavy editor.\n- Keep sensitive screenshots local.\n\nEverything runs locally. Screenshot Binder does not upload images, require an account, or run a background service.",
        category: "Productivity",
        keywords: ["screenshot", "contact sheet", "combine images", "image grid", "support handoff", "QA screenshots", "PNG export"],
        accent: Color(hue: 0.706, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
