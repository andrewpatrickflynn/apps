import SwiftUI

@main
struct TinyClientFollowUpListApp: App {
    private let config = PortfolioAppConfig(
        title: "Tiny Client Follow-Up List",
        shortDescription: "Track client follow-ups, next actions, due dates, and export a local CSV list.",
        detailDescription: "Track client follow-ups, next actions, due dates, and export a local CSV list.",
        category: "Business or Productivity",
        keywords: ["client follow up", "follow up list", "freelancer CRM", "sales follow up", "lead tracker", "client tracker", "next action", "consultant tool", "agency follow up", "local CRM"],
        accent: Color(hue: 0.225, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
