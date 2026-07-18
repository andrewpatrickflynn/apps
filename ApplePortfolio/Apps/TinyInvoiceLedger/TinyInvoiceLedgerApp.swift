import SwiftUI

@main
struct TinyInvoiceLedgerApp: App {
    private let config = PortfolioAppConfig(
        title: "Tiny Invoice Ledger",
        shortDescription: "Track invoices and export clean CSV records without setting up a spreadsheet.",
        detailDescription: "Tiny Invoice Ledger gives freelancers and small operators a simple local place to track invoice numbers, clients, due dates, amounts, and paid status.\n\nUse Tiny Invoice Ledger to:\n\n- Track open and paid invoice totals.\n- Spot overdue invoices.\n- Save a small local ledger.\n- Export CSV records for bookkeeping.\n\nEverything runs locally. Tiny Invoice Ledger does not upload invoice data, require an account, or sync to a cloud service.",
        category: "Business",
        keywords: ["invoice tracker", "invoice ledger", "freelancer invoice", "paid invoices", "overdue invoices", "CSV export", "small business"],
        accent: Color(hue: 0.794, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
