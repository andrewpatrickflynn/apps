param(
    [string]$BundlePrefix = "com.andre.portfolio",
    [string]$TeamId = "",
    [string]$MinimumIOS = "17.0"
)

$ErrorActionPreference = "Stop"
$root = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$out = Join-Path $root "ApplePortfolio"
$metadataOut = Join-Path $root "apple-launch-assets"

function New-CleanDirectory([string]$Path) {
    if (Test-Path -LiteralPath $Path) {
        Remove-Item -LiteralPath $Path -Recurse -Force
    }
    New-Item -ItemType Directory -Force -Path $Path | Out-Null
}

function Get-Section([string]$Text, [string]$Heading) {
    $pattern = "(?ms)^### " + [regex]::Escape($Heading) + "\s*\r?\n(?<body>.*?)(?=^#{1,3} |\z)"
    $match = [regex]::Match($Text, $pattern)
    if ($match.Success) { return $match.Groups["body"].Value.Trim() }
    return ""
}

function Get-H1Name([string]$Text, [string]$Fallback) {
    $match = [regex]::Match($Text, "(?m)^#\s+(?<value>.+?)(?:\s+launch plan)?\s*$")
    if ($match.Success) { return $match.Groups["value"].Value.Trim() }
    return $Fallback
}

function Get-H2Section([string]$Text, [string]$Heading) {
    $pattern = "(?ms)^## " + [regex]::Escape($Heading) + "\s*\r?\n(?<body>.*?)(?=^## |\z)"
    $match = [regex]::Match($Text, $pattern)
    if ($match.Success) { return $match.Groups["body"].Value.Trim() }
    return ""
}

function Get-BoldField([string]$Text, [string]$Name) {
    $pattern = "\*\*" + [regex]::Escape($Name) + ":\*\*\s*(?<value>.+)"
    $match = [regex]::Match($Text, $pattern)
    if ($match.Success) { return $match.Groups["value"].Value.Trim() }
    return ""
}

function Get-BulletField([string]$Text, [string]$Name) {
    $pattern = "(?mi)^\s*-\s*" + [regex]::Escape($Name) + ":\s*(?<value>.+?)\s*$"
    $match = [regex]::Match($Text, $pattern)
    if ($match.Success) { return $match.Groups["value"].Value.Trim() }
    return ""
}

function Convert-ToBundleSlug([string]$Name) {
    $chars = New-Object System.Collections.Generic.List[string]
    for ($i = 0; $i -lt $Name.Length; $i++) {
        $ch = $Name[$i]
        if ($i -gt 0 -and [char]::IsUpper($ch) -and [char]::IsLower($Name[$i - 1])) {
            $chars.Add(".")
        }
        $chars.Add([string]$ch)
    }
    $joined = ($chars -join "").ToLowerInvariant()
    return ($joined -replace "[^a-z0-9]+", "." -replace "\.{2,}", "." -replace "^\.+|\.+$", "")
}

function Convert-ToSwiftString([string]$Value) {
    if ($null -eq $Value) { $Value = "" }
    return '"' + ($Value -replace "\\", "\\" -replace '"', '\"' -replace "`r", "" -replace "`n", "\n") + '"'
}

function Convert-ToXmlText([string]$Value) {
    return [System.Security.SecurityElement]::Escape($Value)
}

function Convert-ToKeywords([string]$Value) {
    if ([string]::IsNullOrWhiteSpace($Value)) { return @("local", "private", "productivity") }
    $clean = $Value -replace "(?m)^\s*-\s*", ""
    if ($clean -match ",") {
        return $clean.Split(",") | ForEach-Object { $_.Trim() } | Where-Object { $_ } | Select-Object -First 10
    }
    return $clean.Split("`n") | ForEach-Object { $_.Trim() } | Where-Object { $_ } | Select-Object -First 10
}

function New-IconSet([string]$AssetPath, [string]$Seed) {
    $iconPath = Join-Path $AssetPath "AppIcon.appiconset"
    New-Item -ItemType Directory -Force -Path $iconPath | Out-Null
    $sizes = @(
        @{ idiom="iphone"; size="20x20"; scale="2x"; px=40 },
        @{ idiom="iphone"; size="20x20"; scale="3x"; px=60 },
        @{ idiom="iphone"; size="29x29"; scale="2x"; px=58 },
        @{ idiom="iphone"; size="29x29"; scale="3x"; px=87 },
        @{ idiom="iphone"; size="40x40"; scale="2x"; px=80 },
        @{ idiom="iphone"; size="40x40"; scale="3x"; px=120 },
        @{ idiom="iphone"; size="60x60"; scale="2x"; px=120 },
        @{ idiom="iphone"; size="60x60"; scale="3x"; px=180 },
        @{ idiom="ipad"; size="20x20"; scale="1x"; px=20 },
        @{ idiom="ipad"; size="20x20"; scale="2x"; px=40 },
        @{ idiom="ipad"; size="29x29"; scale="1x"; px=29 },
        @{ idiom="ipad"; size="29x29"; scale="2x"; px=58 },
        @{ idiom="ipad"; size="40x40"; scale="1x"; px=40 },
        @{ idiom="ipad"; size="40x40"; scale="2x"; px=80 },
        @{ idiom="ipad"; size="76x76"; scale="1x"; px=76 },
        @{ idiom="ipad"; size="76x76"; scale="2x"; px=152 },
        @{ idiom="ipad"; size="83.5x83.5"; scale="2x"; px=167 },
        @{ idiom="ios-marketing"; size="1024x1024"; scale="1x"; px=1024 }
    )
    Add-Type -AssemblyName System.Drawing
    $hash = [Math]::Abs($Seed.GetHashCode())
    $c1 = [System.Drawing.Color]::FromArgb(255, 40 + ($hash % 120), 60 + (($hash / 7) % 120), 100 + (($hash / 13) % 120))
    $c2 = [System.Drawing.Color]::FromArgb(255, 20 + (($hash / 17) % 80), 25 + (($hash / 23) % 90), 35 + (($hash / 29) % 100))
    $images = @()
    foreach ($s in $sizes) {
        $file = "icon-$($s.px).png"
        $full = Join-Path $iconPath $file
        $bmp = New-Object System.Drawing.Bitmap($s.px, $s.px)
        $g = [System.Drawing.Graphics]::FromImage($bmp)
        $brush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
            (New-Object System.Drawing.Rectangle(0,0,$s.px,$s.px)),
            $c1,
            $c2,
            [System.Drawing.Drawing2D.LinearGradientMode]::ForwardDiagonal
        )
        $g.FillRectangle($brush, 0, 0, $s.px, $s.px)
        $fontSize = [Math]::Max(10, [int]($s.px / 3.1))
        $font = New-Object System.Drawing.Font("Segoe UI", $fontSize, [System.Drawing.FontStyle]::Bold, [System.Drawing.GraphicsUnit]::Pixel)
        $initials = (($Seed -replace "([a-z])([A-Z])", '$1 $2').Split(" ", [System.StringSplitOptions]::RemoveEmptyEntries) | Select-Object -First 2 | ForEach-Object { $_.Substring(0,1).ToUpperInvariant() }) -join ""
        $fmt = New-Object System.Drawing.StringFormat
        $fmt.Alignment = [System.Drawing.StringAlignment]::Center
        $fmt.LineAlignment = [System.Drawing.StringAlignment]::Center
        $g.DrawString($initials, $font, [System.Drawing.Brushes]::White, (New-Object System.Drawing.RectangleF(0,0,$s.px,$s.px)), $fmt)
        $bmp.Save($full, [System.Drawing.Imaging.ImageFormat]::Png)
        $g.Dispose(); $bmp.Dispose()
        $images += @{ idiom=$s.idiom; size=$s.size; scale=$s.scale; filename=$file }
    }
    @{ images=$images; info=@{ version=1; author="xcode" } } | ConvertTo-Json -Depth 5 | Set-Content -Encoding UTF8 (Join-Path $iconPath "Contents.json")
}

New-CleanDirectory $out
New-Item -ItemType Directory -Force -Path $metadataOut | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $out "Shared") | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $out "Apps") | Out-Null

$appDirs = Get-ChildItem -Path $root -Directory | Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName "launch-plan.md") } | Sort-Object Name
$apps = foreach ($dir in $appDirs) {
    $plan = Get-Content -Raw -LiteralPath (Join-Path $dir.FullName "launch-plan.md")
    $displayName = Get-BoldField $plan "Name"
    if (-not $displayName) { $displayName = Get-H1Name $plan $dir.Name }
    $price = Get-BoldField $plan "Launch price"
    if (-not $price) { $price = Get-BulletField $plan "Price test" }
    if (-not $price) {
        $pricing = Get-H2Section $plan "Pricing"
        $priceMatch = [regex]::Match($pricing, "\$\d+(?:\.\d{2})?")
        if ($priceMatch.Success) { $price = $priceMatch.Value + " one-time" }
    }
    $category = Get-BoldField $plan "Category"
    if (-not $category) { $category = Get-BulletField $plan "Category" }
    if (-not $category) { $category = "Productivity" }
    $short = Get-Section $plan "Short description"
    if (-not $short) { $short = Get-BoldField $plan "Short description" }
    if (-not $short) { $short = Get-BulletField $plan "Short description" }
    if (-not $short) { $short = Get-BulletField $plan "One-line pitch" }
    if (-not $short) { $short = Get-H2Section $plan "Store positioning" }
    $description = Get-Section $plan "Description"
    if (-not $description) { $description = $short }
    $terms = Get-Section $plan "Search terms"
    if (-not $terms) { $terms = Get-H2Section $plan "Primary keywords" }
    if (-not $terms) { $terms = Get-H2Section $plan "Search keywords" }
    if (-not $terms) { $terms = Get-BulletField $plan "Keywords" }
    [pscustomobject]@{
        Folder=$dir.Name
        Target=$dir.Name
        DisplayName=$displayName
        BundleId=($BundlePrefix + "." + (Convert-ToBundleSlug $dir.Name))
        Category=$category
        Price=$price
        ShortDescription=$short
        Description=$description
        Keywords=(Convert-ToKeywords $terms)
        Sku=("ios-" + (Convert-ToBundleSlug $dir.Name))
    }
}

$sharedSwift = @'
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
                        Text(config.keywords.joined(separator: " • "))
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
'@
$sharedSwift | Set-Content -Encoding UTF8 (Join-Path $out "Shared\PortfolioUtilityRootView.swift")

$project = New-Object System.Text.StringBuilder
[void]$project.AppendLine("name: ApplePortfolio")
[void]$project.AppendLine("options:")
[void]$project.AppendLine("  bundleIdPrefix: $BundlePrefix")
[void]$project.AppendLine("settings:")
[void]$project.AppendLine("  base:")
[void]$project.AppendLine("    IPHONEOS_DEPLOYMENT_TARGET: '$MinimumIOS'")
if ($TeamId) {
    [void]$project.AppendLine("    DEVELOPMENT_TEAM: $TeamId")
}
[void]$project.AppendLine("targets:")

$metadataRows = @()
$trackerRows = @()
foreach ($app in $apps) {
    $appPath = Join-Path $out ("Apps\" + $app.Target)
    $assetPath = Join-Path $appPath "Assets.xcassets"
    New-Item -ItemType Directory -Force -Path $appPath | Out-Null
    New-Item -ItemType Directory -Force -Path $assetPath | Out-Null
    @{ info=@{ version=1; author="xcode" } } | ConvertTo-Json -Depth 4 | Set-Content -Encoding UTF8 (Join-Path $assetPath "Contents.json")
    New-IconSet $assetPath $app.DisplayName

    $keywordsSwift = ($app.Keywords | ForEach-Object { Convert-ToSwiftString $_ }) -join ", "
    $hash = [Math]::Abs($app.Target.GetHashCode())
    $hue = [Math]::Round(($hash % 360) / 360.0, 3)
    $mainSwift = @"
import SwiftUI

@main
struct $($app.Target)App: App {
    private let config = PortfolioAppConfig(
        title: $(Convert-ToSwiftString $app.DisplayName),
        shortDescription: $(Convert-ToSwiftString $app.ShortDescription),
        detailDescription: $(Convert-ToSwiftString $app.Description),
        category: $(Convert-ToSwiftString $app.Category),
        keywords: [$keywordsSwift],
        accent: Color(hue: $hue, saturation: 0.72, brightness: 0.72)
    )

    var body: some Scene {
        WindowGroup {
            PortfolioUtilityRootView(config: config)
        }
    }
}
"@
    $mainSwift | Set-Content -Encoding UTF8 (Join-Path $appPath ($app.Target + "App.swift"))

    $info = @"
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleDisplayName</key>
    <string>$(Convert-ToXmlText $app.DisplayName)</string>
    <key>UILaunchScreen</key>
    <dict/>
    <key>UISupportedInterfaceOrientations</key>
    <array>
        <string>UIInterfaceOrientationPortrait</string>
        <string>UIInterfaceOrientationLandscapeLeft</string>
        <string>UIInterfaceOrientationLandscapeRight</string>
    </array>
</dict>
</plist>
"@
    $info | Set-Content -Encoding UTF8 (Join-Path $appPath "Info.plist")

    [void]$project.AppendLine("  $($app.Target):")
    [void]$project.AppendLine("    type: application")
    [void]$project.AppendLine("    platform: iOS")
    [void]$project.AppendLine("    sources:")
    [void]$project.AppendLine("      - path: Shared")
    [void]$project.AppendLine("      - path: Apps/$($app.Target)")
    [void]$project.AppendLine("    settings:")
    [void]$project.AppendLine("      base:")
    [void]$project.AppendLine("        PRODUCT_BUNDLE_IDENTIFIER: $($app.BundleId)")
    [void]$project.AppendLine("        INFOPLIST_FILE: Apps/$($app.Target)/Info.plist")
    [void]$project.AppendLine("        ASSETCATALOG_COMPILER_APPICON_NAME: AppIcon")
    [void]$project.AppendLine("        MARKETING_VERSION: '1.0'")
    [void]$project.AppendLine("        CURRENT_PROJECT_VERSION: '1'")
    [void]$project.AppendLine("        CODE_SIGN_STYLE: Automatic")

    $metadataRows += [pscustomobject]@{
        App=$app.DisplayName; Target=$app.Target; BundleId=$app.BundleId; SKU=$app.Sku; Category=$app.Category; Price=$app.Price
        Subtitle=$app.ShortDescription; Keywords=($app.Keywords -join ", "); PrivacyPolicyUrl=""; SupportUrl=""; MarketingUrl=""
    }
    $trackerRows += [pscustomobject]@{
        App=$app.DisplayName; Target=$app.Target; BundleId=$app.BundleId; SourceGenerated="YES"; IconGenerated="YES"
        AppStoreRecordCreated="NO"; BundleIdRegistered="NO"; ArchiveUploaded="NO"; ScreenshotsUploaded="NO"; PrivacyAnswered="NO"; SubmittedForReview="NO"
    }
}

$project.ToString() | Set-Content -Encoding UTF8 (Join-Path $out "project.yml")
$metadataRows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $metadataOut "app-store-connect-values.csv")
$trackerRows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $metadataOut "apple-submission-tracker.csv")

$runbook = @'
# Apple portfolio launch runbook

Generated {{APP_COUNT}} iOS app targets under `ApplePortfolio`.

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
'@
$runbook = $runbook.Replace("{{APP_COUNT}}", [string]$apps.Count)
$runbook | Set-Content -Encoding UTF8 (Join-Path $metadataOut "apple-launch-runbook.md")

Write-Host "Generated $($apps.Count) iOS app targets in $out"
Write-Host "Metadata: $(Join-Path $metadataOut 'app-store-connect-values.csv')"
Write-Host "Tracker:  $(Join-Path $metadataOut 'apple-submission-tracker.csv')"
