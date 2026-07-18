import SwiftUI

@main
struct ReceiptPhotoSorterApp: App {
    private let config = PortfolioAppConfig(
        title: "Receipt Photo Sorter",
        shortDescription: "Organize receipt photos locally before bookkeeping or reimbursement.",
        detailDescription: "Receipt Photo Sorter helps you import receipt images, tag vendor/category/date/amount, copy photos into sorted folders, and export a clean CSV index.\n\nEverything runs locally. Receipt Photo Sorter does not upload receipt images, require an account, or call an OCR service in v1.",
        category: "Business",
        keywords: ["receipt organizer", "receipt photos", "expense photos", "receipt index", "business receipts", "CSV export", "local organizer"],
        accent: Color(hue: 0.014, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
