import SwiftUI

@main
struct TinyChoreWheelApp: App {
    private let config = PortfolioAppConfig(
        title: "Tiny Chore Wheel",
        shortDescription: "Spin chores and tiny tasks for families, classrooms, and small teams.",
        detailDescription: "Spin chores and tiny tasks for families, classrooms, and small teams.",
        category: "Productivity",
        keywords: ["chore wheel", "chore spinner", "random chore picker", "classroom job picker", "task spinner", "family chores", "chore chart"],
        accent: Color(hue: 0.289, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
