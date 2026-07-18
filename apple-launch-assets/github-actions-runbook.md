# GitHub Actions launch path

This repo is now ready for the GitHub/macOS-runner route.

## What the workflows do

- `.github/workflows/apple-ios-simulator-build.yml`
  - Generates `ApplePortfolio.xcodeproj` on a GitHub-hosted macOS runner.
  - Builds one selected iOS target for the simulator with signing disabled.
  - Use this first to prove the generated SwiftUI project compiles.

- `.github/workflows/apple-ios-archive-upload-template.yml`
  - Generates the project.
  - Archives one selected target for iOS.
  - Exports an IPA with automatic signing.
  - Uploads the IPA to App Store Connect using API-key secrets.

## Required GitHub secrets for upload

Add these under GitHub repo Settings > Secrets and variables > Actions:

- `APPLE_TEAM_ID`
- `ASC_KEY_ID`
- `ASC_ISSUER_ID`
- `ASC_API_KEY_P8`

Create the App Store Connect API key at App Store Connect > Users and Access > Integrations > App Store Connect API.

## First build test

After pushing to GitHub:

1. Open the repo on GitHub.
2. Go to Actions.
3. Run `Apple iOS simulator build`.
4. Use `FolderPulse` as the first target.

## First upload test

After the simulator build passes and the App Store Connect app record exists:

1. Add the four secrets above.
2. Register/reserve the app bundle ID if needed.
3. Run `Apple iOS archive upload template`.
4. Use `FolderPulse` first.
5. In App Store Connect, attach the uploaded build to the listing and submit for review.

## Recommended target order

Launch higher-price utility/business apps first:

1. TinyInvoiceLedger
2. FolderPulse
3. CsvColumnCleaner
4. ScreenshotBinder
5. ReceiptPhotoSorter
6. FilenameBatchButler
7. ImageResizeDesk

Then move through the $3.99 and $2.99 micro-app catalog.
