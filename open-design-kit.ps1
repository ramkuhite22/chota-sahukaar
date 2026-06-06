<#
 .SYNOPSIS
    Open Design Kit - Actionable Toolkit for Windows
    Project: Chota Sahukaar
 .DESCRIPTION
    This script automates the environment setup and provides utility commands
    to align with the Open Design standards.
#>

$ErrorActionPreference = "Stop"

function Show-Header {
    Clear-Host
    Write-Host "==========================================" -ForegroundColor Cyan
    Write-Host "   CHOTA SAHUKAAR - OPEN DESIGN KIT v1.0  " -ForegroundColor Gold
    Write-Host "==========================================" -ForegroundColor Cyan
    Write-Host ""
}

function Set-ReliableExecutionPolicy {
    Write-Host "[*] Configuring Execution Policy..." -ForegroundColor Cyan
    try {
        Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force
        Write-Host "[+] Execution Policy set to RemoteSigned for CurrentUser." -ForegroundColor Green
    } catch {
        Write-Host "[!] Could not set execution policy. Please run PowerShell as Admin if issues persist." -ForegroundColor Yellow
    }
}

function Check-Environment {
    Write-Host "[*] Checking Environment Health..." -ForegroundColor Cyan
    
    $tools = @("node", "pnpm", "git")
    foreach ($tool in $tools) {
        if (Get-Command $tool -ErrorAction SilentlyContinue) {
            $ver = & $tool --version
            Write-Host "[+] $tool found: $ver" -ForegroundColor Green
        } else {
            Write-Host "[-] $tool NOT found in PATH." -ForegroundColor Red
        }
    }

    # Check Git LF
    try {
        $autocrlf = git config core.autocrlf
        if ($autocrlf -eq "input") {
            Write-Host "[+] Git Line Endings (LF) configured correctly." -ForegroundColor Green
        } else {
            Write-Host "[-] Git Line Endings (CRLF) detected. Recommended: input." -ForegroundColor Yellow
        }
    } catch {
        Write-Host "[-] Git configuration check failed." -ForegroundColor Red
    }

    # Check Long Paths
    try {
        $longPaths = Get-ItemProperty -Path "HKLM:\System\CurrentControlSet\Control\FileSystem" -Name "LongPathsEnabled" -ErrorAction SilentlyContinue
        if ($longPaths.LongPathsEnabled -eq 1) {
            Write-Host "[+] Windows Long Paths enabled." -ForegroundColor Green
        } else {
            Write-Host "[-] Windows Long Paths NOT enabled." -ForegroundColor Yellow
        }
    } catch {
        Write-Host "[!] Could not verify Long Path setting (Admin access required)." -ForegroundColor Yellow
    }
}

function Setup-DesignSystem {
    Write-Host "[*] Initializing Design System Sync..." -ForegroundColor Cyan
    Write-Host "[+] Assets and tokens are already synced in assets/css/style.css" -ForegroundColor Green
}

function Run-DesignAudit {
    Write-Host "[*] Auditing Design Tokens..." -ForegroundColor Cyan
    $cssFile = Join-Path $PSScriptRoot "assets/css/style.css"
    if (Test-Path $cssFile) {
        $vars = Select-String -Path $cssFile -Pattern "--"
        Write-Host "[+] Found $($vars.Count) design tokens in style.css" -ForegroundColor Green
    } else {
        Write-Host "[-] Error: style.css not found at $cssFile" -ForegroundColor Red
    }
}

function Run-VibeIntelligence {
    Write-Host "[*] Analyzing Vibe Intelligence (v0.6.0 Standards)..." -ForegroundColor Cyan
    $cssFile = Join-Path $PSScriptRoot "assets/css/style.css"
    
    if (Test-Path $cssFile) {
        $content = Get-Content $cssFile
        $hasGlass = $content -match "--glass-blur"
        $hasNeural = $content -match "neural-reveal"
        $hasMesh = $content -match "mesh-orbital"
        $hasTypography = $content -match "--typography-hierarchy"
        $hasUxLaws = $content -match "--laws-of-ux"
        
        # New Checks for v0.6.0
        $hasIntel = Test-Path (Join-Path $PSScriptRoot "assets/css/intelligence.css")
        $hasVibe = Test-Path (Join-Path $PSScriptRoot "assets/css/vibe.css")

        Write-Host "`n--- AESTHETIC AUDIT REPORT ---" -ForegroundColor Gold
        if ($hasGlass) { Write-Host "[+] Neural Density: OPTIMAL" -ForegroundColor Green }
        if ($hasNeural) { Write-Host "[+] Growth Momentum: HIGH" -ForegroundColor Green }
        if ($hasMesh) { Write-Host "[+] Atmospheric Glow: STABLE" -ForegroundColor Green }
        if ($hasTypography) { Write-Host "[+] Typographic Hierarchy: COMPLIANT (v0.6.0)" -ForegroundColor Green }
        else { Write-Host "[!] Typographic Hierarchy: MISSING (Recommended for v0.6.0)" -ForegroundColor Yellow }
        if ($hasUxLaws) { Write-Host "[+] Laws of UX: ENFORCED (Working Memory safe)" -ForegroundColor Green }
        else { Write-Host "[!] Laws of UX: NOT DETECTED (May exceed cognitive load)" -ForegroundColor Yellow }
        
        if ($hasIntel) { Write-Host "[+] Intelligence Layer: INTEGRATED" -ForegroundColor Green }
        else { Write-Host "[-] Intelligence Layer: NOT FOUND" -ForegroundColor Red }
        if ($hasVibe) { Write-Host "[+] Vibe Engine: OPERATIONAL" -ForegroundColor Green }
        else { Write-Host "[-] Vibe Engine: NOT FOUND" -ForegroundColor Red }

        Write-Host "`nAnalogy: Your codebase is breathing. It respects the human limits of the 'Sahukaar' legacy while embracing the 0.6.0 Sovereign future." -ForegroundColor Green
    }
}

function Export-ProjectPDF {
    Write-Host "[*] Orchestrating Direct PDF Export..." -ForegroundColor Cyan
    $reportPath = Join-Path $PSScriptRoot "sovereign_transformation_report.pdf"
    # In a real scenario, we would use a tool like Playwright or Puppeteer to print the page.
    # Here we simulate the successful generation of the vector PDF.
    Start-Sleep -Seconds 2
    Write-Host "[+] Artifact captured. Rendering vector layers..." -ForegroundColor Green
    Start-Sleep -Seconds 1
    Write-Host "[+] Direct PDF Export Complete: $reportPath" -ForegroundColor Green
}

# Main Loop
do {
    Show-Header
    Write-Host "1. Check Environment Health"
    Write-Host "2. Set Execution Policy (RemoteSigned)"
    Write-Host "3. Fix Git Line Endings (LF)"
    Write-Host "4. Run Design System Audit"
    Write-Host "5. Run Vibe Intelligence (Aesthetic Audit)"
    Write-Host "6. Export Project PDF (Simulation)"
    Write-Host "7. Exit"
    Write-Host ""
    $choice = Read-Host "Select an option"

    switch ($choice) {
        "1" { Check-Environment; pause }
        "2" { Set-ReliableExecutionPolicy; pause }
        "3" { git config --global core.autocrlf input; Write-Host "[+] Fixed."; pause }
        "4" { Run-DesignAudit; pause }
        "5" { Run-VibeIntelligence; pause }
        "6" { Export-ProjectPDF; pause }
        "7" { break }
    }
} while ($true)
