# Apple portfolio launch runbook

Generated 70 iOS app targets under `ApplePortfolio`.

## Build on your Mac

1. Install Xcode from the Mac App Store.
2. Install XcodeGen: `brew install xcodegen`.
3. Copy this folder to the Mac.
4. From `ApplePortfolio`, run: `xcodegen generate`.
5. Open `ApplePortfolio.xcodeproj`.
6. In Xcode, select your Apple developer team and confirm signing for each target.
7. Archive the highest-priority target first: Product > Archive.
8. Upload from Organizer to App Store Connect.

## App Store Connect launch loop

For each row in `apple-launch-assets/app-store-connect-values.csv`:

1. Register the explicit Bundle ID if Xcode automatic signing does not create it.
2. App Store Connect > Apps > + > New App.
3. Use the app name, bundle ID, SKU, category, subtitle, keywords, privacy policy URL, and support URL from the CSV.
4. Fill App Privacy. Current generated apps are local-only and do not collect data unless you add analytics, ads, accounts, cloud sync, or purchases.
5. Upload screenshots.
6. Pick the uploaded build.
7. Submit for review.

## Profit order

Start with higher-priced business/utilities before the novelty/list apps: Tiny Invoice Ledger, Folder Pulse, CSV Column Cleaner, Screenshot Binder, Receipt Photo Sorter, Filename Batch Butler, Image Resize Desk, then the $2.99 small workflow apps.
