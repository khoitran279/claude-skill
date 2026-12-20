# Cai dat repo va skill tren Windows 10. Chay bang PowerShell (khong can admin).
# Chay lai nhieu lan van an toan: repo da co thi chi cap nhat.
# Dung: powershell -ExecutionPolicy Bypass -File .\install-windows.ps1

$ErrorActionPreference = "Continue"
$tools  = Join-Path $HOME "tools"
$skills = Join-Path $HOME ".claude\skills"
$failed = @()

function Step($msg) { Write-Host "`n=== $msg ===" -ForegroundColor Cyan }

function Refresh-Path {
    $env:Path = [Environment]::GetEnvironmentVariable("Path", "Machine") + ";" +
                [Environment]::GetEnvironmentVariable("Path", "User")
}

function Ensure-Tool($cmd, $wingetId) {
    if (Get-Command $cmd -ErrorAction SilentlyContinue) {
        Write-Host "OK: $cmd"
    } else {
        Write-Host "Installing $wingetId ..."
        winget install --id $wingetId -e --silent --accept-package-agreements --accept-source-agreements
        Refresh-Path
        if (-not (Get-Command $cmd -ErrorAction SilentlyContinue)) {
            Write-Host "WARN: $cmd not found after install. Close and reopen PowerShell, then run again." -ForegroundColor Yellow
            $script:failed += "tool:$cmd"
        }
    }
}

function Ensure-Repo($url, $name, $path = $null) {
    if (-not $path) { $path = Join-Path $tools $name }
    if (Test-Path (Join-Path $path ".git")) {
        Write-Host "Updating $name"
        git -C $path pull --ff-only
    } else {
        Write-Host "Cloning $name"
        git clone --depth 1 $url $path
    }
    if (-not (Test-Path $path)) { $script:failed += "repo:$name" }
}

function Ensure-Junction($link, $target) {
    if (-not (Test-Path $target)) {
        Write-Host "WARN: missing target $target" -ForegroundColor Yellow
        $script:failed += "link:$link"
        return
    }
    if (Test-Path $link) { Remove-Item $link -Force -Recurse -ErrorAction SilentlyContinue }
    New-Item -ItemType Junction -Path $link -Target $target | Out-Null
    Write-Host "Linked $link"
}

Step "1/6 Base tools (winget)"
if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Host "winget not found. Install 'App Installer' from the Microsoft Store, then run again." -ForegroundColor Red
    exit 1
}
Ensure-Tool git    "Git.Git"
Ensure-Tool node   "OpenJS.NodeJS.LTS"
Ensure-Tool ffmpeg "Gyan.FFmpeg"
Ensure-Tool uv     "astral-sh.uv"
Ensure-Tool fnm    "Schniz.fnm"
Ensure-Tool python "Python.Python.3.12"

Step "2/6 Clone repos into $tools"
New-Item -ItemType Directory -Path $tools -Force | Out-Null
Ensure-Repo "https://github.com/doorlessai/explainer-video"       "explainer-video"
Ensure-Repo "https://github.com/cth9191/animate"                  "animate"
Ensure-Repo "https://github.com/Vincentwei1021/video-shotcraft"   "video-shotcraft"
Ensure-Repo "https://github.com/nexu-io/open-design"              "open-design"
# Video skills (xem CHON-SKILL.md). lemo-opuscar clone thang vao ~\lemo-opuscar vi skill cua no tim thu vien o day.
Ensure-Repo "https://github.com/Kianzzz/xilo-opus-video"          "xilo-opus-video"
Ensure-Repo "https://github.com/lemomo-ai/lemo-opuscar"           "lemo-opuscar" (Join-Path $HOME "lemo-opuscar")
Ensure-Repo "https://github.com/chuspeeism/dashi-animationstyle"  "dashi-animationstyle"
Ensure-Repo "https://github.com/alchaincyf/huashu-art-motion"     "huashu-art-motion"
Ensure-Repo "https://github.com/WaterDJiang/Wattter_openSkills"   "Wattter_openSkills"
Ensure-Repo "https://github.com/solplum/anything2video"           "anything2video"
Ensure-Repo "https://github.com/khoitran279/claude-skill"         "claude-skill"

Step "3/6 Link skills into $skills"
New-Item -ItemType Directory -Path $skills -Force | Out-Null
Ensure-Junction (Join-Path $skills "explainer-video") (Join-Path $tools "explainer-video\skills\explainer-video")
Ensure-Junction (Join-Path $skills "animate")         (Join-Path $tools "animate\plugins\animate\skills\animate")
Ensure-Junction (Join-Path $skills "video-shotcraft") (Join-Path $tools "video-shotcraft")
Ensure-Junction (Join-Path $skills "xilo-opus-video")      (Join-Path $tools "xilo-opus-video\skills\xilo-opus-video")
Ensure-Junction (Join-Path $skills "lemo-opuscar")         (Join-Path $HOME "lemo-opuscar\plugin\skills\lemo-opuscar")
Ensure-Junction (Join-Path $skills "dashi-animationstyle") (Join-Path $tools "dashi-animationstyle")
Ensure-Junction (Join-Path $skills "huashu-art-motion")    (Join-Path $tools "huashu-art-motion")
Ensure-Junction (Join-Path $skills "wtt-code-video-studio") (Join-Path $tools "Wattter_openSkills\wattter_skills\wtt-code-video-studio")
Ensure-Junction (Join-Path $skills "anything2video")       (Join-Path $tools "anything2video")
Ensure-Junction (Join-Path $skills "mg-styles-15")         (Join-Path $tools "claude-skill\skills\mg-styles-15")

Step "4/6 explainer-video + Playwright + faster-whisper"
Push-Location (Join-Path $tools "explainer-video")
npm install --no-audit --no-fund
if ($LASTEXITCODE -ne 0) { $failed += "npm:explainer-video" }
Pop-Location
npm i -g playwright
npx playwright install chromium
if ($LASTEXITCODE -ne 0) { $failed += "playwright-chromium" }
python -m pip install --user faster-whisper
if ($LASTEXITCODE -ne 0) { $failed += "pip:faster-whisper" }

Step "5/6 open-design (needs Node 24)"
if (Get-Command fnm -ErrorAction SilentlyContinue) {
    fnm env --use-on-cd | Out-String | Invoke-Expression
    fnm install 24
    fnm use 24
    node -v
    Push-Location (Join-Path $tools "open-design")
    corepack enable
    corepack pnpm install
    if ($LASTEXITCODE -ne 0) { $failed += "pnpm:open-design" }
    Pop-Location
} else {
    $failed += "fnm-missing"
}

Step "6/6 Summary"
if ($failed.Count -eq 0) {
    Write-Host "Done. Reopen Claude Code to see the skills: explainer-video, animate, video-shotcraft, xilo-opus-video, lemo-opuscar, dashi-animationstyle, huashu-art-motion, wtt-code-video-studio, anything2video, mg-styles-15." -ForegroundColor Green
    Write-Host "To run open-design: open a NEW PowerShell, then:"
    Write-Host "  fnm env --use-on-cd | Out-String | Invoke-Expression; fnm use 24"
    Write-Host "  cd $tools\open-design; corepack pnpm tools-dev"
} else {
    Write-Host "Finished with problems:" -ForegroundColor Yellow
    $failed | ForEach-Object { Write-Host "  - $_" }
    Write-Host "Copy this list and send it to Claude."
}
