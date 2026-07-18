import SwiftUI

@main
struct CsvColumnCleanerApp: App {
    private let config = PortfolioAppConfig(
        title: "CSV Column Cleaner",
        shortDescription: "Clean messy CSV columns locally before imports fail.",
        detailDescription: "Clean messy CSV columns locally before imports fail.",
        category: "Productivity",
        keywords: ["CSV cleaner", "clean CSV", "CSV column trim", "dedupe CSV", "spreadsheet cleanup", "CRM import cleaner", "ecommerce CSV cleaner"],
        accent: Color(hue: 0.694, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
