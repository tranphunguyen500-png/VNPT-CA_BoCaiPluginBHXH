param(
    [string]$TargetDir = "D:\VNPT-CA_BoCaiPlugin",
    [string]$SourceZip = "D:\VNPT-CA Plugin_Setup_1.0.2.7_PROD_signed.zip",
    [string]$OutputZip = "D:\VNPT-CA_BoCaiPlugin.zip"
)

$scriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null

# 1. Di chuyen file .zip bo cai VNPT-CA Plugin (neu ton tai)
$destZip = Join-Path $TargetDir (Split-Path -Leaf $SourceZip)
if (Test-Path -LiteralPath $SourceZip) {
    Move-Item -LiteralPath $SourceZip -Destination $destZip -Force
    Write-Host "[OK] Da di chuyen file .zip vao $TargetDir" -ForegroundColor Green
} elseif (Test-Path -LiteralPath $destZip) {
    Write-Host "[OK] File .zip da nam san trong $TargetDir" -ForegroundColor Green
} else {
    Write-Host "[CANH BAO] Khong thay $SourceZip." -ForegroundColor Yellow
    Write-Host "           Hay tai bo cai tu VNPT-BHXH (Tro ly -> Tai plugin ky so) va chep vao $TargetDir" -ForegroundColor Yellow
}

# 2. Sao chep 2 file huong dan & script cai nhanh tu cung thu muc repo
foreach ($f in @("cai_dat_nhanh.bat", "HUONG_DAN_CAI_VNPT-CA.md")) {
    $src = Join-Path $scriptRoot $f
    $dst = Join-Path $TargetDir $f
    if (Test-Path -LiteralPath $src) {
        if ($src -ne $dst) {
            Copy-Item -LiteralPath $src -Destination $dst -Force
        }
        Write-Host "[OK] Da chuan bi $f" -ForegroundColor Green
    } else {
        Write-Host "[LOI] Khong tim thay $src" -ForegroundColor Red
    }
}

# 3. Nen thanh 1 file .zip de tien luu Google Drive / USB
Compress-Archive -Path $TargetDir -DestinationPath $OutputZip -Force
Write-Host "[OK] Da nen thanh $OutputZip" -ForegroundColor Green

Write-Host "`nDanh sach file trong $TargetDir :" -ForegroundColor Cyan
Get-ChildItem -LiteralPath $TargetDir | Select-Object Name, Length
explorer.exe $TargetDir
