# Flutter 전체 환경 일괄 빌드 스크립트 (Windows)
# 사용법: .\build_all.ps1

$ErrorActionPreference = "Stop"

Write-Host "=== Flutter 전체 환경 빌드 시작 ===" -ForegroundColor Cyan

# Android APK
Write-Host "`n[1/4] Android APK 빌드 중..." -ForegroundColor Yellow
flutter build apk
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

# Android App Bundle
Write-Host "`n[2/4] Android App Bundle 빌드 중..." -ForegroundColor Yellow
flutter build appbundle
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

# Web
Write-Host "`n[3/4] Web 빌드 중..." -ForegroundColor Yellow
flutter build web
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

# Windows
Write-Host "`n[4/4] Windows 빌드 중..." -ForegroundColor Yellow
flutter build windows
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "`n=== 모든 빌드 완료 ===" -ForegroundColor Green
