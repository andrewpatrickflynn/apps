import SwiftUI

@main
struct TinyClassroomGroupMakerApp: App {
    private let config = PortfolioAppConfig(
        title: "Tiny Classroom Group Maker",
        shortDescription: "Make random classroom groups, keep local group history, and export groups to CSV.",
        detailDescription: "Make random classroom groups, keep local group history, and export groups to CSV.",
        category: "Education or Productivity",
        keywords: ["classroom groups", "random groups", "student groups", "group maker", "teacher tool", "class groups", "team maker", "education game", "workshop groups", "random teams"],
        accent: Color(hue: 0.106, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
