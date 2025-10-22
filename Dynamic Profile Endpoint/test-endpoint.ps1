# Test script for the /me endpoint

Write-Host "Testing GET /me endpoint..." -ForegroundColor Cyan
Write-Host ""

try {
    $response = Invoke-RestMethod -Uri "http://localhost:5235/me" -Method Get -ErrorAction Stop
    
    Write-Host "✓ Success! Response received:" -ForegroundColor Green
    Write-Host ""
    Write-Host "Status: $($response.status)" -ForegroundColor Yellow
    Write-Host "Email: $($response.user.email)" -ForegroundColor Yellow
    Write-Host "Name: $($response.user.name)" -ForegroundColor Yellow
    Write-Host "Stack: $($response.user.stack)" -ForegroundColor Yellow
    Write-Host "Timestamp: $($response.timestamp)" -ForegroundColor Yellow
    Write-Host "Cat Fact: $($response.fact)" -ForegroundColor Yellow
    Write-Host ""
    
    # Verify required fields
    Write-Host "Verification:" -ForegroundColor Cyan
    if ($response.status -eq "success") {
        Write-Host "✓ Status field is correct" -ForegroundColor Green
    } else {
        Write-Host "✗ Status field is incorrect" -ForegroundColor Red
    }
    
    if ($response.user -and $response.user.email -and $response.user.name -and $response.user.stack) {
        Write-Host "✓ User object has all required fields" -ForegroundColor Green
    } else {
        Write-Host "✗ User object is missing fields" -ForegroundColor Red
    }
    
    if ($response.timestamp) {
        Write-Host "✓ Timestamp field is present" -ForegroundColor Green
    } else {
        Write-Host "✗ Timestamp field is missing" -ForegroundColor Red
    }
    
    if ($response.fact) {
        Write-Host "✓ Cat fact field is present" -ForegroundColor Green
    } else {
        Write-Host "✗ Cat fact field is missing" -ForegroundColor Red
    }
    
    Write-Host ""
    Write-Host "Full JSON Response:" -ForegroundColor Cyan
    $response | ConvertTo-Json -Depth 3
    
} catch {
    Write-Host "✗ Error: $_" -ForegroundColor Red
    Write-Host "Make sure the server is running on http://localhost:5235" -ForegroundColor Yellow
}

