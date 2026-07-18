import SwiftUI

@main
struct MiniLostLibraryBookNotesApp: App {
    private let config = PortfolioAppConfig(
        title: "Mini Lost Library Book Notes",
        shortDescription: "Keep a simple local list of lost library book notes by person, book, date, place, status, and notes.",
        detailDescription: "Keep a simple local list of lost library book notes by person, book, date, place, status, and notes.",
        category: "Lifestyle or Productivity",
        keywords: ["lost library book", "library book notes", "kids book tracker", "school library book", "book return notes", "local book list", "lost book checklist", "family library notes"],
        accent: Color(hue: 0.4, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
