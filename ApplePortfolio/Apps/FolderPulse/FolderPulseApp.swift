import SwiftUI

@main
struct FolderPulseApp: App {
    private let config = PortfolioAppConfig(
        title: "Folder Pulse",
        shortDescription: "Know what is inside every important folder without opening them one by one.",
        detailDescription: "Folder Pulse gives you a clear, read-only view of the folders you care about. Add project deliveries, photo archives, handoff folders, or downloads and compare their size, file count, subfolder count, last change, and empty status in one place.\n\nEverything runs locally. Folder Pulse does not upload your files, inspect their contents, or require an account.\n\nUse Folder Pulse to:\n\n- Verify client and project handoffs before delivery.\n- Spot unexpectedly empty folders.\n- Compare archive and download sizes.\n- Export a clean CSV inventory.\n- Re-scan saved folders without browsing to each one again.",
        category: "Utilities & tools",
        keywords: ["folder size", "folder compare", "empty folder", "file count", "directory size", "folder inventory", "disk utility"],
        accent: Color(hue: 0.942, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
