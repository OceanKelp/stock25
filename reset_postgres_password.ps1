# PostgreSQL Password Reset Script
# Run this as Administrator

$newPassword = "postgres123"
$pgPath = "C:\Program Files\PostgreSQL\17\bin"
$pgData = "C:\Program Files\PostgreSQL\17\data"
$serviceName = "postgresql-x64-17"

Write-Host "Stopping PostgreSQL service..." -ForegroundColor Yellow
Stop-Service $serviceName -Force

Write-Host "Backing up pg_hba.conf..." -ForegroundColor Yellow
Copy-Item "$pgData\pg_hba.conf" "$pgData\pg_hba.conf.backup"

Write-Host "Modifying authentication to trust..." -ForegroundColor Yellow
(Get-Content "$pgData\pg_hba.conf") -replace 'scram-sha-256', 'trust' | Set-Content "$pgData\pg_hba.conf"

Write-Host "Starting PostgreSQL service..." -ForegroundColor Yellow
Start-Service $serviceName
Start-Sleep -Seconds 3

Write-Host "Resetting postgres user password..." -ForegroundColor Yellow
& "$pgPath\psql.exe" -U postgres -c "ALTER USER postgres WITH PASSWORD '$newPassword';"

Write-Host "Restoring original authentication method..." -ForegroundColor Yellow
Copy-Item "$pgData\pg_hba.conf.backup" "$pgData\pg_hba.conf" -Force

Write-Host "Restarting PostgreSQL service..." -ForegroundColor Yellow
Restart-Service $serviceName

Write-Host "`nPassword has been reset to: $newPassword" -ForegroundColor Green
Write-Host "You can now connect using: psql -U postgres" -ForegroundColor Green
