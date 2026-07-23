param(
    [string]$BrandName = "Andrew Flynn Apps",
    [string]$SupportEmail = "",
    [string]$WebsiteBaseUrl = "",
    [int]$DaysPerApp = 2
)

$ErrorActionPreference = "Stop"
$root = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$out = Join-Path $root "marketing-assets"
$appOut = Join-Path $out "apps"
New-Item -ItemType Directory -Force -Path $appOut | Out-Null

function Get-Section([string]$Text, [string]$Heading) {
    $pattern = "(?ms)^### " + [regex]::Escape($Heading) + "\s*\r?\n(?<body>.*?)(?=^#{1,3} |\z)"
    $match = [regex]::Match($Text, $pattern)
    if ($match.Success) { return $match.Groups["body"].Value.Trim() }
    return ""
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

function Get-H1Name([string]$Text, [string]$Fallback) {
    $match = [regex]::Match($Text, "(?m)^#\s+(?<value>.+?)(?:\s+launch plan)?\s*$")
    if ($match.Success) { return $match.Groups["value"].Value.Trim() }
    return $Fallback
}

function Get-Price([string]$Plan) {
    $price = Get-BoldField $Plan "Launch price"
    if (-not $price) { $price = Get-BulletField $Plan "Price test" }
    if (-not $price) {
        $pricing = Get-H2Section $Plan "Pricing"
        $match = [regex]::Match($pricing, "\$\d+(?:\.\d{2})?")
        if ($match.Success) { $price = $match.Value }
    }
    if (-not $price) { $price = "$2.99" }
    return $price
}

function Get-Keywords([string]$Plan) {
    $terms = Get-Section $Plan "Search terms"
    if (-not $terms) { $terms = Get-H2Section $Plan "Primary keywords" }
    if (-not $terms) { $terms = Get-H2Section $Plan "Search keywords" }
    if (-not $terms) { $terms = Get-BulletField $Plan "Keywords" }
    if (-not $terms) { return @("local utility", "private productivity", "simple tracker") }
    $clean = $terms -replace "(?m)^\s*-\s*", ""
    if ($clean -match ",") {
        return @($clean.Split(",") | ForEach-Object { $_.Trim() } | Where-Object { $_ } | Select-Object -First 12)
    }
    return @($clean.Split("`n") | ForEach-Object { $_.Trim() } | Where-Object { $_ } | Select-Object -First 12)
}

function Get-Short([string]$Plan) {
    $short = Get-Section $Plan "Short description"
    if (-not $short) { $short = Get-BoldField $Plan "Short description" }
    if (-not $short) { $short = Get-BulletField $Plan "Short description" }
    if (-not $short) { $short = Get-BulletField $Plan "One-line pitch" }
    if (-not $short) { $short = Get-H2Section $Plan "Store positioning" }
    if (-not $short) { $short = "A small private utility that keeps one everyday workflow simple and local." }
    return ($short -replace "\s+", " ").Trim()
}

function Get-Description([string]$Plan, [string]$Short) {
    $description = Get-Section $Plan "Description"
    if (-not $description) { $description = Get-H2Section $Plan "Store positioning" }
    if (-not $description) { $description = $Short }
    return $description.Trim()
}

function Get-Category([string]$Plan, [string]$Name) {
    $category = Get-BoldField $Plan "Category"
    if (-not $category) { $category = Get-BulletField $Plan "Category" }
    if (-not $category) {
        if ($Name -match "Invoice|Quote|Deposit|Mileage|Client|Receipt|Refund") { $category = "Business" }
        elseif ($Name -match "Logic|Bingo|Spinner|Raffle|Decision|Puzzle") { $category = "Entertainment / Games" }
        elseif ($Name -match "Password|Watermark|Screenshot|CSV|Folder|Image|Markdown|Text") { $category = "Productivity / Utilities" }
        else { $category = "Lifestyle / Productivity" }
    }
    return $category
}

function Get-Audience([string]$Name, [string]$Category) {
    if ($Name -match "Invoice|Quote|Deposit|Mileage|Client|Receipt|Refund|Scope") { return "freelancers, solo operators, bookkeepers, consultants, and small service businesses" }
    if ($Name -match "Classroom|Lesson|Homework|Field Trip|Permission|Library") { return "teachers, tutors, parents, homeschoolers, and classroom helpers" }
    if ($Name -match "Pantry|Freezer|Fridge|Plant|Pet|Chore|Allowance|Lunchbox|Snack|Gift|Party|Costume|Backpack|Vacation|Road Trip") { return "busy households, parents, caregivers, roommates, and organizers" }
    if ($Name -match "Screenshot|Watermark|Markdown|CSV|Folder|Filename|Image|Text|Password|QR") { return "creators, admins, analysts, students, and desk workers who want a focused local tool" }
    if ($Name -match "Logic|Bingo|Spinner|Raffle|Decision|Pomodoro") { return "people who like quick games, meeting facilitators, and productivity-minded teams" }
    return "people who want a fast, private, no-account utility for a specific recurring job"
}

function Get-ChannelPlan([string]$Name) {
    $channels = New-Object System.Collections.Generic.List[string]
    $channels.Add("Microsoft Store organic search: exact-problem title/subtitle, 5-8 screenshots, benefit-led first screenshot.")
    $channels.Add("Apple App Store organic search: title/subtitle/keyword field only; keep description natural and avoid price mentions.")
    if ($Name -match "Invoice|Quote|Deposit|Mileage|Client|Receipt|Refund|Scope") {
        $channels.Add("Reddit/communities: freelancer, bookkeeping, small-business admin threads; lead with local CSV/export and no subscription.")
        $channels.Add("Search ads test: exact match terms around invoice tracker, receipt sorter, mileage log, quote pad.")
    } elseif ($Name -match "Classroom|Lesson|Homework|Field Trip|Permission|Library") {
        $channels.Add("Pinterest/teacher groups: visual checklist screenshots and printable workflow language.")
        $channels.Add("Search ads test: teacher planner, classroom tracker, permission slip tracker, homework log.")
    } elseif ($Name -match "Pantry|Freezer|Fridge|Plant|Pet|Chore|Allowance|Lunchbox|Snack|Gift|Party|Costume|Backpack|Vacation|Road Trip") {
        $channels.Add("Pinterest/Facebook groups: household organization, parenting, meal prep, travel prep.")
        $channels.Add("Short-form demos: before/after messy list to clean tracker in 20 seconds.")
    } elseif ($Name -match "Logic|Bingo|Spinner|Raffle|Decision|Pomodoro") {
        $channels.Add("Short-form demos: satisfying interaction loop, quick-play or meeting icebreaker positioning.")
        $channels.Add("Store ads test: low-cost entertainment/productivity keywords with strict CPA cap.")
    } else {
        $channels.Add("LinkedIn/Twitter: desk utility demos for admins, analysts, creators, and operators.")
        $channels.Add("Search ads test: exact utility terms; pause if CPA exceeds two paid downloads.")
    }
    return $channels
}

function Get-SafeSlug([string]$Value) {
    return ($Value -replace "[^A-Za-z0-9]+", "-" -replace "^-|-$", "").ToLowerInvariant()
}

$apps = foreach ($dir in Get-ChildItem -Path $root -Directory | Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName "launch-plan.md") } | Sort-Object Name) {
    $plan = Get-Content -Raw -LiteralPath (Join-Path $dir.FullName "launch-plan.md")
    $name = Get-BoldField $plan "Name"
    if (-not $name) { $name = Get-BulletField $plan "Product name" }
    if (-not $name) { $name = Get-H1Name $plan $dir.Name }
    $short = Get-Short $plan
    [pscustomobject]@{
        Folder=$dir.Name
        Name=$name
        Slug=(Get-SafeSlug $name)
        Category=(Get-Category $plan $name)
        Price=(Get-Price $plan)
        Short=$short
        Description=(Get-Description $plan $short)
        Keywords=(Get-Keywords $plan)
        Audience=(Get-Audience $name (Get-Category $plan $name))
        Channels=(Get-ChannelPlan $name)
    }
}

$rows = @()
$calendar = @()
$adRows = @()
$day = 1

foreach ($app in $apps) {
    $kw = $app.Keywords
    $primary = if ($kw.Count) { $kw[0] } else { "local utility" }
    $secondary = if ($kw.Count -gt 1) { $kw[1] } else { "private productivity" }
    $headline = "$($app.Name): $($app.Short)"
    if ($headline.Length -gt 115) { $headline = $headline.Substring(0, 112).TrimEnd() + "..." }
    $landingUrl = if ($WebsiteBaseUrl) { $WebsiteBaseUrl.TrimEnd("/") + "/" + $app.Slug } else { "/apps/" + $app.Slug }
    $keywordList = $kw -join ", "
    $appleKeywordField = $kw -join ","
    $bt = [char]96
    $budgetText = '$5-$10'
    $screenshotPlan = @(
        "Hero: show the main screen with the promise `"Solve $primary locally`".",
        "Workflow: show adding or editing a real sample item.",
        "Proof: show saved list, totals, count, status, or before/after result.",
        "Export/privacy: show local CSV/export or no-account privacy cue.",
        "Use case: show a realistic example for $($app.Audience)."
    )

    $md = @"
# $($app.Name) marketing brief

## Positioning

- Primary audience: $($app.Audience).
- Core promise: $($app.Short)
- Store category: $($app.Category)
- Launch price test: $($app.Price)
- Landing page path: $landingUrl

## ASO keyword cluster

- Primary: $primary
- Secondary: $secondary
- Supporting: $keywordList

## Microsoft Store listing angle

Use a direct problem/solution opening. Microsoft currently recommends strong screenshots and requires store-listing completion before certification. Use 5-8 screenshots where possible.

Suggested short description:

> $($app.Short)

Suggested first 300 words:

$($app.Description)

Why it works:

- It names the workflow clearly.
- It positions the app as local/private/no-account where supported by the product.
- It avoids exaggerated automation, compliance, security, health, legal, or financial claims.

## Apple App Store listing angle

Do not mention price in the description; Apple already localizes and displays pricing. Keep keywords in title/subtitle/keyword field instead of stuffing the description.

Suggested subtitle:

> $($app.Short)

Suggested keyword field draft:

$bt$appleKeywordField$bt

## Screenshot storyboard

$($screenshotPlan | ForEach-Object { "- $_" } | Out-String)
## Launch posts

### LinkedIn / X

Built a tiny, focused app for $($app.Audience): $($app.Name).

$($app.Short)

No giant platform. No account maze. Just the small workflow handled cleanly.

### Reddit/community

I made a small local utility for a recurring annoyance: $($app.Name).

It is meant for $($app.Audience). The main idea is simple: $($app.Short)

I’m looking for blunt feedback on whether this solves the real workflow or needs one more field before launch.

### Email / newsletter

Subject: A tiny app for $primary

I built $($app.Name), a focused utility for $($app.Audience).

$($app.Short)

It is designed as a small paid tool, not a subscription platform. If this workflow is something you hit often, it should pay for itself by removing one little recurring mess.

## Paid experiment

- Start with exact-match search terms around: $primary, $secondary.
- Daily test budget: $budgetText until there are 100 listing visits or 10 downloads.
- Kill rule: pause if spend exceeds 2x app price without a paid conversion.
- Improve first: icon, first screenshot, subtitle, then price.

## Landing page section

Headline: $($app.Name)

Subhead: $($app.Short)

Body:

$($app.Description)

CTA: Get $($app.Name)
"@
    $briefPath = Join-Path $appOut ($app.Slug + ".md")
    $md | Set-Content -Encoding UTF8 -LiteralPath $briefPath

    $rows += [pscustomobject]@{
        App=$app.Name; Folder=$app.Folder; Category=$app.Category; Audience=$app.Audience; Price=$app.Price
        PrimaryKeyword=$primary; SecondaryKeyword=$secondary; Keywords=($kw -join ", ")
        MicrosoftShortDescription=$app.Short; AppleSubtitle=$app.Short; LandingPage=$landingUrl
        Brief=("marketing-assets/apps/" + $app.Slug + ".md")
    }
    $calendar += [pscustomobject]@{ Day=$day; App=$app.Name; Channel="Store listing"; Asset="Publish optimized Microsoft/Apple listing, screenshots, privacy URL"; Goal="Conversion baseline" }
    $calendar += [pscustomobject]@{ Day=($day + 1); App=$app.Name; Channel="Organic social/community"; Asset="Post launch copy from app brief"; Goal="Qualitative feedback + first clicks" }
    $adRows += [pscustomobject]@{ App=$app.Name; Platform="Microsoft Store Ads / Search"; Campaign="Exact problem keywords"; Keywords="$primary; $secondary"; Budget="$5-$10/day"; KillRule="Pause after 2x price spend without paid conversion" }
    $day += $DaysPerApp
}

$rows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $out "all-app-marketing-matrix.csv")
$calendar | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $out "90-day-launch-content-calendar.csv")
$adRows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $out "paid-test-plan.csv")

$index = @'
# Portfolio marketing pack

Generated: {{GENERATED_AT}}

Apps covered: {{APP_COUNT}}

## Operating principles

- Use the first screenshot as the promise, not decoration.
- Use 5-8 Microsoft Store screenshots when possible; one is the minimum, but more gives shoppers confidence.
- Keep Apple descriptions natural. Put keywords in title, subtitle, and keyword fields; do not stuff the description.
- Do not mention price inside Apple descriptions because store pricing is localized and shown separately.
- Run tiny paid tests only after organic listing quality is decent.
- Optimize in this order: first screenshot, subtitle/short description, keyword set, price, then feature scope.

## Launch sequence

1. Business/admin utilities with higher prices.
2. Creator/file utilities.
3. Household organization apps.
4. Classroom/family workflow apps.
5. Games/decision spinners as low-friction novelty tests.

## Generated files

- `all-app-marketing-matrix.csv`
- `90-day-launch-content-calendar.csv`
- `paid-test-plan.csv`
- `apps/*.md` per-app briefs

## Source-backed rules used

- Microsoft listing guidance: concise/descriptive names, compelling descriptions, consistent visuals.
- Microsoft Store submission FAQ: use 5-8 high-quality screenshots per supported device type when possible.
- Apple product page guidance: avoid unnecessary keyword stuffing and avoid price references in descriptions.
- Apple Product Page Optimization: test app icons, screenshots, and previews.
'@
$index = $index.Replace("{{GENERATED_AT}}", (Get-Date -Format "yyyy-MM-dd HH:mm:ss"))
$index = $index.Replace("{{APP_COUNT}}", [string]$apps.Count)
$index | Set-Content -Encoding UTF8 (Join-Path $out "portfolio-marketing-playbook.md")

Write-Host "Generated marketing pack for $($apps.Count) apps in $out"
