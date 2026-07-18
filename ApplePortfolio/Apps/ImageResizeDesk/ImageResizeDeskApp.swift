import SwiftUI

@main
struct ImageResizeDeskApp: App {
    private let config = PortfolioAppConfig(
        title: "Image Resize Desk",
        shortDescription: "Batch resize images locally without uploading them.",
        detailDescription: "Image Resize Desk helps you select images, choose a max edge size, add an output suffix, and export resized JPG or PNG copies to a local folder.\n\nEverything runs locally. Image Resize Desk does not upload images, require an account, or sync to a cloud service.",
        category: "Photo & video / Productivity",
        keywords: ["image resize", "batch resize", "photo resize", "resize jpg", "resize png", "image utility", "local images"],
        accent: Color(hue: 0.328, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
