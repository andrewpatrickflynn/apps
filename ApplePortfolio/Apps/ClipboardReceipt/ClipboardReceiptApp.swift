import SwiftUI

@main
struct ClipboardReceiptApp: App {
    private let config = PortfolioAppConfig(
        title: "Clipboard Receipt",
        shortDescription: "Turn clipboard fragments into a clean exportable receipt without uploading anything.",
        detailDescription: "Clipboard Receipt helps you collect text snippets from your clipboard, redact sensitive-looking details, and export a clean local record as CSV or TXT.\n\nUse Clipboard Receipt to:\n\n- Capture notes copied from apps, browsers, tickets, and documents.\n- Redact emails, phone numbers, and long numbers before exporting.\n- Keep a temporary session receipt without an account or cloud sync.\n- Export clean CSV or TXT records for follow-up work.\n\nEverything runs locally. Clipboard Receipt does not upload clipboard contents, require an account, or run a background cloud service.",
        category: "Productivity",
        keywords: ["clipboard history", "clipboard export", "clipboard notes", "redact text", "local clipboard", "productivity", "CSV export"],
        accent: Color(hue: 0.111, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
