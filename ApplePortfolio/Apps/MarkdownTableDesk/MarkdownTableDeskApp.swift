import SwiftUI

@main
struct MarkdownTableDeskApp: App {
    private let config = PortfolioAppConfig(
        title: "Markdown Table Desk",
        shortDescription: "Convert CSV, TSV, or pasted rows into Markdown tables without a web upload.",
        detailDescription: "Convert CSV, TSV, or pasted rows into Markdown tables without a web upload.",
        category: "Productivity",
        keywords: ["markdown table", "CSV to markdown", "table formatter", "markdown editor", "TSV to markdown", "pipe table", "documentation table"],
        accent: Color(hue: 0.356, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
