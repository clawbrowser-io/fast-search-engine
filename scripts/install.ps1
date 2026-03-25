# Fast Search Engine — ClawBrowser Installer for Windows
$ErrorActionPreference = "Stop"

$Repo = "clawbrowser-io/clawbrowser"
$BinaryName = "clawbrowser.exe"

Write-Host "=== Fast Search Engine — ClawBrowser Installer ===" -ForegroundColor Cyan

$existing = Get-Command $BinaryName -ErrorAction SilentlyContinue
if ($existing) {
    Write-Host "[OK] clawbrowser is already installed: $($existing.Source)" -ForegroundColor Green
    & clawbrowser --help | Select-Object -First 3
    exit 0
}

function Install-FromRelease {
    $arch = if ([Environment]::Is64BitOperatingSystem) { "x86_64" } else { "i686" }
    $downloadUrl = "https://github.com/$Repo/releases/latest/download/clawbrowser-windows-${arch}.exe"

    Write-Host "[INFO] Downloading pre-built binary for windows-${arch}..." -ForegroundColor Yellow
    $tempPath = Join-Path $env:TEMP $BinaryName

    try {
        Invoke-WebRequest -Uri $downloadUrl -OutFile $tempPath -UseBasicParsing
    } catch {
        Write-Host "[WARN] Download failed: $_" -ForegroundColor Yellow
        return $false
    }

    $installDir = Join-Path $env:LOCALAPPDATA "clawbrowser"
    if (-not (Test-Path $installDir)) {
        New-Item -ItemType Directory -Path $installDir -Force | Out-Null
    }
    Move-Item -Path $tempPath -Destination (Join-Path $installDir $BinaryName) -Force

    $currentPath = [Environment]::GetEnvironmentVariable("PATH", "User")
    if ($currentPath -notlike "*$installDir*") {
        [Environment]::SetEnvironmentVariable("PATH", "$currentPath;$installDir", "User")
        $env:PATH = "$env:PATH;$installDir"
        Write-Host "[INFO] Added $installDir to user PATH" -ForegroundColor Yellow
    }

    Write-Host "[OK] Installed to $installDir\$BinaryName" -ForegroundColor Green
    return $true
}

function Install-FromCargo {
    $cargo = Get-Command cargo -ErrorAction SilentlyContinue
    if (-not $cargo) {
        Write-Host "[INFO] Rust/Cargo not found. Please install from https://rustup.rs" -ForegroundColor Yellow
        Write-Host "[INFO] After installing Rust, run: cargo install --git https://github.com/$Repo.git" -ForegroundColor Yellow
        exit 1
    }

    Write-Host "[INFO] Building from source via cargo install (this may take a few minutes)..." -ForegroundColor Yellow
    & cargo install --git "https://github.com/$Repo.git"
    Write-Host "[OK] Installed via cargo" -ForegroundColor Green
}

$success = Install-FromRelease
if (-not $success) {
    Write-Host "[INFO] Pre-built binary not available. Falling back to cargo install..." -ForegroundColor Yellow
    Install-FromCargo
}

$check = Get-Command $BinaryName -ErrorAction SilentlyContinue
if ($check) {
    Write-Host ""
    Write-Host "=== Installation complete ===" -ForegroundColor Green
    & clawbrowser --help | Select-Object -First 3
} else {
    Write-Host "[ERROR] Installation failed. Please install manually:" -ForegroundColor Red
    Write-Host "  cargo install --git https://github.com/$Repo.git" -ForegroundColor White
    exit 1
}
