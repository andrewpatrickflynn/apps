# Apple Portfolio Store Launch

This repository contains generated SwiftUI/iOS versions of the 70-app utility portfolio, plus GitHub Actions workflows for macOS-runner builds and App Store Connect upload preparation.

## Contents

- `ApplePortfolio/` — XcodeGen project source with 70 iOS targets.
- `apple-launch-assets/app-store-connect-values.csv` — App Store Connect names, bundle IDs, SKUs, subtitles, keywords, prices, and launch metadata.
- `apple-launch-assets/apple-submission-tracker.csv` — per-app launch tracker.
- `apple-launch-assets/apple-launch-runbook.md` — local Mac/Xcode launch steps.
- `apple-launch-assets/github-actions-runbook.md` — GitHub Actions setup and upload steps.
- `.github/workflows/apple-ios-simulator-build.yml` — manual simulator build workflow.
- `.github/workflows/apple-ios-archive-upload-template.yml` — guarded archive/upload workflow template.

## First GitHub Actions test

1. Push this repo to GitHub.
2. Open the Actions tab.
3. Run `Apple iOS simulator build`.
4. Use `FolderPulse` as the first target.

## First App Store Connect upload

Before using the archive/upload workflow, add these GitHub Actions secrets:

- `APPLE_TEAM_ID`
- `ASC_KEY_ID`
- `ASC_ISSUER_ID`
- `ASC_API_KEY_P8`

Then create the app record in App Store Connect and run the archive/upload workflow for one target at a time.
