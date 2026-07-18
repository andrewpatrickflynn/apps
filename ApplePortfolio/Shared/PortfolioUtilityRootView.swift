import SwiftUI

struct PortfolioAppConfig {
    let title: String
    let shortDescription: String
    let detailDescription: String
    let category: String
    let keywords: [String]
    let accent: Color
}

struct PortfolioUtilityRootView: View {
    let config: PortfolioAppConfig
    @State private var items: [UtilityItem] = UtilityItem.samples
    @State private var draft = ""

    var body: some View {
        NavigationStack {
            List {
                Section {
                    VStack(alignment: .leading, spacing: 10) {
                        Text(config.shortDescription)
                            .font(.headline)
                        Text("Private by design. Your notes stay on this device.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 6)
                }

                Section("Quick capture") {
                    HStack {
                        TextField("Add a local note", text: $draft)
                            .textInputAutocapitalization(.sentences)
                        Button("Add") {
                            let trimmed = draft.trimmingCharacters(in: .whitespacesAndNewlines)
                            guard !trimmed.isEmpty else { return }
                            items.insert(UtilityItem(title: trimmed, isDone: false), at: 0)
                            draft = ""
                        }
                    }
                }

                Section("Today") {
                    ForEach($items) { $item in
                        Toggle(item.title, isOn: $item.isDone)
                    }
                    .onDelete { items.remove(atOffsets: $0) }
                }

                Section("About") {
                    Text(config.detailDescription)
                    if !config.keywords.isEmpty {
                        Text(config.keywords.joined(separator: " â€¢ "))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle(config.title)
            .toolbar {
                EditButton()
            }
        }
        .tint(config.accent)
    }
}

struct UtilityItem: Identifiable {
    let id = UUID()
    var title: String
    var isDone: Bool

    static let samples = [
        UtilityItem(title: "Capture the first item", isDone: false),
        UtilityItem(title: "Review before sending", isDone: false),
        UtilityItem(title: "Export or copy when finished", isDone: true)
    ]
}

#Preview {
    PortfolioUtilityRootView(
        config: PortfolioAppConfig(
            title: "Preview Utility",
            shortDescription: "A compact private utility.",
            detailDescription: "Use this screen to capture, review, and finish a small workflow.",
            category: "Productivity",
            keywords: ["private", "local", "utility"],
            accent: .blue
        )
    )
}
