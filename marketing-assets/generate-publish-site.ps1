param(
    [string]$SiteBaseUrl = "https://andrewpatrickflynn.github.io/apps",
    [string]$BrandName = "Andrew Flynn Apps",
    [string]$SupportEmail = ""
)

$ErrorActionPreference = "Stop"
$root = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$out = Join-Path $root "marketing-assets"
$marketingCsv = Join-Path $root "marketing-assets\all-app-marketing-matrix.csv"
if (-not (Test-Path -LiteralPath $marketingCsv)) {
    throw "Run marketing-assets/generate-marketing-pack.ps1 first."
}

$docs = Join-Path $root "docs"
$appsDir = Join-Path $docs "apps"
$privacyDir = Join-Path $docs "privacy"
$assetsDir = Join-Path $docs "assets"
New-Item -ItemType Directory -Force -Path $appsDir, $privacyDir, $assetsDir | Out-Null

function Html([string]$Value) {
    return [System.Net.WebUtility]::HtmlEncode($Value)
}

function SlugFromBrief([string]$Brief) {
    return [System.IO.Path]::GetFileNameWithoutExtension($Brief)
}

function PriceText([string]$Price) {
    if ([string]::IsNullOrWhiteSpace($Price)) { return "Paid download" }
    return $Price
}

$css = @'
:root { color-scheme: light dark; --bg: #f8fafc; --card: #ffffff; --ink: #101827; --muted: #5b6472; --line: #dbe3ef; --accent: #2563eb; }
@media (prefers-color-scheme: dark) { :root { --bg: #0d1117; --card: #161b22; --ink: #f0f6fc; --muted: #9aa4b2; --line: #30363d; --accent: #58a6ff; } }
* { box-sizing: border-box; }
body { margin: 0; font-family: ui-sans-serif, system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif; background: var(--bg); color: var(--ink); line-height: 1.55; }
main, header, footer { max-width: 1040px; margin: 0 auto; padding: 28px; }
header { padding-top: 56px; }
a { color: var(--accent); }
.hero { display: grid; gap: 12px; }
.eyebrow { color: var(--muted); text-transform: uppercase; letter-spacing: .08em; font-size: .8rem; font-weight: 700; }
h1 { font-size: clamp(2.2rem, 5vw, 4.2rem); line-height: 1; margin: 0; }
h2 { margin-top: 42px; }
.lead { font-size: 1.25rem; color: var(--muted); max-width: 720px; }
.grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(240px, 1fr)); gap: 16px; margin-top: 24px; }
.card { background: var(--card); border: 1px solid var(--line); border-radius: 18px; padding: 18px; box-shadow: 0 8px 28px rgba(15,23,42,.06); }
.card h3 { margin-top: 0; }
.pill { display: inline-flex; border: 1px solid var(--line); border-radius: 999px; padding: 4px 10px; color: var(--muted); font-size: .86rem; margin: 2px; }
.cta { display: inline-block; background: var(--accent); color: white; text-decoration: none; border-radius: 12px; padding: 11px 16px; font-weight: 700; }
.shot { border: 1px dashed var(--line); border-radius: 18px; padding: 26px; color: var(--muted); background: color-mix(in srgb, var(--card), var(--bg)); }
footer { color: var(--muted); font-size: .92rem; }
'@
$css | Set-Content -Encoding UTF8 (Join-Path $assetsDir "style.css")

$apps = Import-Csv -LiteralPath $marketingCsv

$cards = foreach ($app in $apps) {
    $slug = SlugFromBrief $app.Brief
    "<article class='card'><h3><a href='apps/$slug.html'>$(Html $app.App)</a></h3><p>$(Html $app.MicrosoftShortDescription)</p><p><span class='pill'>$(Html $app.Category)</span><span class='pill'>$(Html (PriceText $app.Price))</span></p></article>"
}

$index = @"
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>$BrandName</title>
  <meta name="description" content="Small private utilities for focused everyday workflows.">
  <link rel="stylesheet" href="assets/style.css">
</head>
<body>
  <header class="hero">
    <div class="eyebrow">$BrandName</div>
    <h1>Small apps for specific messes.</h1>
    <p class="lead">A growing catalog of private, local-first utilities for desk work, household organization, classrooms, creators, and tiny business workflows.</p>
  </header>
  <main>
    <section class="grid">
      $($cards -join "`n      ")
    </section>
  </main>
  <footer>© $(Get-Date -Format yyyy) $BrandName. Support: $(if ($SupportEmail) { Html $SupportEmail } else { "contact through the store listing" })</footer>
</body>
</html>
"@
$index | Set-Content -Encoding UTF8 (Join-Path $docs "index.html")

$urlRows = @()
foreach ($app in $apps) {
    $slug = SlugFromBrief $app.Brief
    $kwPills = ($app.Keywords.Split(",") | ForEach-Object { "<span class='pill'>$(Html $_.Trim())</span>" }) -join "`n          "
    $appHtml = @"
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>$(Html $app.App) - $BrandName</title>
  <meta name="description" content="$(Html $app.MicrosoftShortDescription)">
  <link rel="stylesheet" href="../assets/style.css">
</head>
<body>
  <header class="hero">
    <div class="eyebrow">$(Html $app.Category)</div>
    <h1>$(Html $app.App)</h1>
    <p class="lead">$(Html $app.MicrosoftShortDescription)</p>
    <p><a class="cta" href="#store">Get the app</a></p>
  </header>
  <main>
    <section class="grid">
      <div class="card"><h2>Who it is for</h2><p>$(Html $app.Audience)</p></div>
      <div class="card"><h2>Why it exists</h2><p>It turns one recurring small workflow into a clean local checklist or tracker without forcing a giant account-based platform.</p></div>
      <div class="card"><h2>Privacy</h2><p>Designed for local use. See the <a href="../privacy/$slug.html">privacy policy</a>.</p></div>
    </section>
    <h2>Keywords</h2>
    <p>$kwPills</p>
    <h2>Screenshot plan</h2>
    <div class="grid">
      <div class="shot">Hero: the main screen and the core promise.</div>
      <div class="shot">Workflow: adding or editing a realistic example.</div>
      <div class="shot">Proof: saved list, totals, status, or export.</div>
      <div class="shot">Privacy: local/no-account positioning.</div>
    </div>
    <h2 id="store">Store availability</h2>
    <p>Microsoft Store and Apple App Store listings will be linked here after certification.</p>
  </main>
  <footer><a href="../index.html">All apps</a> · <a href="../privacy/$slug.html">Privacy policy</a></footer>
</body>
</html>
"@
    $appHtml | Set-Content -Encoding UTF8 (Join-Path $appsDir "$slug.html")

    $privacyHtml = @"
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>$(Html $app.App) Privacy Policy</title>
  <meta name="description" content="Privacy policy for $(Html $app.App).">
  <link rel="stylesheet" href="../assets/style.css">
</head>
<body>
  <header class="hero">
    <div class="eyebrow">Privacy policy</div>
    <h1>$(Html $app.App)</h1>
    <p class="lead">This app is designed as a local utility. It does not require an account and does not intentionally collect, sell, or share personal information.</p>
  </header>
  <main>
    <h2>Data collection</h2>
    <p>$(Html $app.App) stores the information you enter locally on your device for the app workflow. The app does not operate a server account system.</p>
    <h2>Network use</h2>
    <p>The app is intended to work locally. If a future version adds sync, analytics, advertising, or purchases, this policy and the store privacy disclosures should be updated before release.</p>
    <h2>Third parties</h2>
    <p>The app does not intentionally sell or share personal data with third parties.</p>
    <h2>Support</h2>
    <p>For support, use the contact method shown in the store listing$(if ($SupportEmail) { " or email " + (Html $SupportEmail) } else { "" }).</p>
    <h2>Last updated</h2>
    <p>$(Get-Date -Format "MMMM d, yyyy")</p>
  </main>
  <footer><a href="../apps/$slug.html">Back to $(Html $app.App)</a></footer>
</body>
</html>
"@
    $privacyHtml | Set-Content -Encoding UTF8 (Join-Path $privacyDir "$slug.html")

    $urlRows += [pscustomobject]@{
        App=$app.App
        Folder=$app.Folder
        LandingPageUrl="$($SiteBaseUrl.TrimEnd('/'))/apps/$slug.html"
        PrivacyPolicyUrl="$($SiteBaseUrl.TrimEnd('/'))/privacy/$slug.html"
    }
}

$urlRows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $out "publish-url-map.csv")
Write-Host "Generated site pages for $($apps.Count) apps in $docs"
Write-Host "URL map: $(Join-Path $out 'publish-url-map.csv')"
