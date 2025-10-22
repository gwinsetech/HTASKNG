# Application Management Script
# Usage: .\manage-app.ps1 [start|stop|restart|status]

param(
    [Parameter(Mandatory=$false)]
    [ValidateSet('start', 'stop', 'restart', 'status')]
    [string]$Action = 'status'
)

$ProjectPath = "C:\Program Files\MS\CORES\HTASKNG\HTASKNG\Dynamic Profile Endpoint\Dynamic Profile Endpoint.csproj"
$ProcessName = "Dynamic Profile Endpoint"

function Get-AppProcess {
    return Get-Process | Where-Object {$_.ProcessName -like "*$ProcessName*"}
}

function Start-App {
    $running = Get-AppProcess
    if ($running) {
        Write-Host "❌ Application is already running (PID: $($running.Id))" -ForegroundColor Yellow
        Write-Host "   Use 'stop' or 'restart' to manage it." -ForegroundColor Yellow
        return
    }
    
    Write-Host "🚀 Starting application..." -ForegroundColor Cyan
    Start-Process powershell -ArgumentList "-NoExit", "-Command", "dotnet run --project `"$ProjectPath`""
    Start-Sleep -Seconds 3
    
    $process = Get-AppProcess
    if ($process) {
        Write-Host "✅ Application started successfully (PID: $($process.Id))" -ForegroundColor Green
        Write-Host "   HTTP:  http://localhost:5235/me" -ForegroundColor Yellow
        Write-Host "   HTTPS: https://localhost:7231/me" -ForegroundColor Yellow
        Write-Host "   Swagger: http://localhost:5235/swagger" -ForegroundColor Yellow
    } else {
        Write-Host "⚠️  Application may have failed to start. Check the console window." -ForegroundColor Red
    }
}

function Stop-App {
    $process = Get-AppProcess
    if (-not $process) {
        Write-Host "ℹ️  Application is not running" -ForegroundColor Yellow
        return
    }
    
    Write-Host "⏹️  Stopping application (PID: $($process.Id))..." -ForegroundColor Cyan
    Stop-Process -Id $process.Id -Force -ErrorAction SilentlyContinue
    Start-Sleep -Seconds 1
    
    $stillRunning = Get-AppProcess
    if (-not $stillRunning) {
        Write-Host "✅ Application stopped successfully" -ForegroundColor Green
    } else {
        Write-Host "❌ Failed to stop application" -ForegroundColor Red
    }
}

function Show-Status {
    $process = Get-AppProcess
    if ($process) {
        Write-Host "✅ Application is RUNNING" -ForegroundColor Green
        Write-Host ""
        Write-Host "Process Details:" -ForegroundColor Cyan
        $process | Select-Object ProcessName, Id, StartTime, @{Name="Memory(MB)";Expression={[math]::Round($_.WorkingSet64/1MB, 2)}} | Format-Table
        Write-Host "Endpoints:" -ForegroundColor Cyan
        Write-Host "  HTTP:    http://localhost:5235/me" -ForegroundColor Yellow
        Write-Host "  HTTPS:   https://localhost:7231/me" -ForegroundColor Yellow
        Write-Host "  Swagger: http://localhost:5235/swagger" -ForegroundColor Yellow
    } else {
        Write-Host "⚪ Application is NOT running" -ForegroundColor Gray
        Write-Host ""
        Write-Host "To start: .\manage-app.ps1 start" -ForegroundColor Yellow
    }
}

function Restart-App {
    Write-Host "🔄 Restarting application..." -ForegroundColor Cyan
    Stop-App
    Start-Sleep -Seconds 2
    Start-App
}

# Main execution
switch ($Action) {
    'start' { Start-App }
    'stop' { Stop-App }
    'restart' { Restart-App }
    'status' { Show-Status }
}

