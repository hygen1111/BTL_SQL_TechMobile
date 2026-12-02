
# ==========================================
# CREATE TECHMOBILE SQL PROJECT STRUCTURE
# PowerShell 5.1 compatible
# ==========================================

$ErrorActionPreference = "Stop"

# Automatically detect the folder containing this script
$ProjectPath = $PSScriptRoot

if ([string]::IsNullOrWhiteSpace($ProjectPath)) {
    Write-Host "Cannot detect project folder." -ForegroundColor Red
    exit 1
}

Write-Host "Creating project structure..." -ForegroundColor Cyan
Write-Host $ProjectPath

# ==========================================
# FOLDER LIST
# ==========================================

$directories = @(
    "00_NEN_TANG_GOC_PHAN_NAM",
    "01_TAI_LIEU_THIET_KE",

    "02_SQL\01_DDL",
    "02_SQL\02_DML",
    "02_SQL\03_FUNCTIONS",
    "02_SQL\04_PROCEDURES",
    "02_SQL\05_TRIGGERS",
    "02_SQL\06_INDEXES",
    "02_SQL\07_TESTS",
    "02_SQL\08_QUERIES",
    "02_SQL\09_DEMO",

    "03_BAO_CAO\01_HUY_THIET_KE",
    "03_BAO_CAO\02_NAM_CORE",
    "03_BAO_CAO\03_XUAN_KHUYEN_MAI",
    "03_BAO_CAO\04_BAN_CUOI",

    "04_DATABASE",
    "05_MINH_CHUNG"
)

# ==========================================
# CREATE FOLDERS AND .gitkeep FILES
# ==========================================

foreach ($dir in $directories) {

    $fullPath = Join-Path $ProjectPath $dir

    New-Item -ItemType Directory -Path $fullPath -Force |
        Out-Null

    $gitkeepPath = Join-Path $fullPath ".gitkeep"

    if (-not (Test-Path -LiteralPath $gitkeepPath)) {
        New-Item -ItemType File -Path $gitkeepPath |
            Out-Null
    }

    Write-Host "[OK] $dir" -ForegroundColor Green
}

# ==========================================
# CREATE README.md
# ==========================================

$readmeContent = @'
# TECHMOBILE - SQL SERVER PROJECT

## 1. Project Introduction

Project: Electronic Device Sales Management System.

The system manages laptops, smartphones, technical specifications,
inventory, customers, orders, promotions, warranties and repairs.

## 2. Technologies

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- T-SQL
- GitHub

## 3. Team Members

- Phan Nam: SQL Core, inventory and integration.
- Nguyen Ai Xuan: Promotions and revenue.
- Huy: ERD, database design, 3NF, specifications and repair management.

## 4. Project Structure

- 00_NEN_TANG_GOC_PHAN_NAM: Original SQL files.
- 01_TAI_LIEU_THIET_KE: ERD and database design.
- 02_SQL: SQL source code.
- 03_BAO_CAO: Project reports.
- 04_DATABASE: Database instructions and backup information.
- 05_MINH_CHUNG: SSMS screenshots and test evidence.

## 5. Database

Database name: TechMobile_BTL.

Database engine: Microsoft SQL Server.

## 6. Team Responsibilities

Phan Nam:
Core database, inventory, devices and integration.

Nguyen Ai Xuan:
Promotion management, order calculations and revenue.

Huy:
ERD, relational schema, normalization, specifications,
warranty and repair management.

## 7. Git Workflow

Each member works on a separate Git branch.
Changes must be reviewed before merging into main.

## 8. Notes

The folder 00_NEN_TANG_GOC_PHAN_NAM stores
the original SQL project for reference.

Official SQL source files are maintained in 02_SQL.
'@

$readmePath = Join-Path $ProjectPath "README.md"

if (-not (Test-Path -LiteralPath $readmePath)) {
    Set-Content -LiteralPath $readmePath `
        -Value $readmeContent -Encoding UTF8

    Write-Host "[OK] README.md" -ForegroundColor Green
}
else {
    Write-Host "[SKIP] README.md already exists." -ForegroundColor Yellow
}

# ==========================================
# CREATE .gitignore
# ==========================================

$gitignoreContent = @'
# SQL Server database files
*.bak
*.mdf
*.ldf
*.ndf
*.trn

# Temporary files
*.log
*.tmp

# Private configuration
.env
*.local

# Windows
Thumbs.db
Desktop.ini

# VS Code
.vscode/
'@

$gitignorePath = Join-Path $ProjectPath ".gitignore"

if (-not (Test-Path -LiteralPath $gitignorePath)) {
    Set-Content -LiteralPath $gitignorePath `
        -Value $gitignoreContent -Encoding UTF8

    Write-Host "[OK] .gitignore" -ForegroundColor Green
}
else {
    Write-Host "[SKIP] .gitignore already exists." -ForegroundColor Yellow
}

# ==========================================
# FINISH
# ==========================================

Write-Host ""
Write-Host "======================================" -ForegroundColor Cyan
Write-Host "PROJECT STRUCTURE CREATED SUCCESSFULLY" -ForegroundColor Green
Write-Host "======================================" -ForegroundColor Cyan

Write-Host ""
Write-Host "Project folder: $ProjectPath" -ForegroundColor Cyan
Write-Host ""

tree $ProjectPath /F

Write-Host ""
Write-Host "DONE!" -ForegroundColor Green
