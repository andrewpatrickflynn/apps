import SwiftUI

@main
struct MeetingCostClockApp: App {
    private let config = PortfolioAppConfig(
        title: "Meeting Cost Clock",
        shortDescription: "Estimate how much a meeting costs by role, hourly rate, and duration.",
        detailDescription: "Estimate how much a meeting costs by role, hourly rate, and duration.",
        category: "Productivity",
        keywords: ["meeting cost calculator", "meeting timer", "meeting cost clock", "productivity calculator", "time cost calculator", "meeting budget", "work cost calculator"],
        accent: Color(hue: 0.533, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
