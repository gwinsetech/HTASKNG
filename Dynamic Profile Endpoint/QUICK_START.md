# Quick Start Guide - Profile Endpoint API

## 🚀 Get Started in 3 Steps

### Step 1: Configure Your Profile

Edit `appsettings.json` and update your information:

```json
{
  "UserProfile": {
    "Email": "your.actual.email@example.com",
    "Name": "Your Actual Name",
    "Stack": ".NET 8.0/ASP.NET Core"
  }
}
```

### Step 2: Run the Application

Open PowerShell in the project directory and run:

```powershell
dotnet run
```

You should see output like:
```
info: Microsoft.Hosting.Lifetime[14]
      Now listening on: http://localhost:5235
info: Microsoft.Hosting.Lifetime[14]
      Now listening on: https://localhost:7231
```

### Step 3: Test the Endpoint

#### Option 1: Using PowerShell
```powershell
Invoke-RestMethod -Uri "http://localhost:5235/me" | ConvertTo-Json
```

#### Option 2: Using Browser
Navigate to: `http://localhost:5235/me`

#### Option 3: Using Swagger UI
Navigate to: `http://localhost:5235/swagger`

#### Option 4: Using curl
```bash
curl http://localhost:5235/me
```

## ✅ Expected Response

```json
{
  "status": "success",
  "user": {
    "email": "your.actual.email@example.com",
    "name": "Your Actual Name",
    "stack": ".NET 8.0/ASP.NET Core"
  },
  "timestamp": "2025-10-22T22:29:34.631Z",
  "fact": "A cat's purr vibrates at a frequency of 25 to 150 Hz."
}
```

## 🎯 What to Verify

1. ✅ Status is "success"
2. ✅ User object contains your configured information
3. ✅ Timestamp is in ISO 8601 format
4. ✅ Fact contains a random cat fact

## 🔄 Test Dynamic Behavior

Run the same request multiple times and observe:
- **Timestamp** changes with each request
- **Cat fact** may change with each request (randomized by the external API)

```powershell
# Run this multiple times
Invoke-RestMethod -Uri "http://localhost:5235/me"
```

## 🐛 Troubleshooting

### Port Already in Use
If port 5235 is already in use, edit `Properties/launchSettings.json` and change the port numbers.

### Cat Facts API Down
If the external API is unavailable, you'll see:
```json
{
  "fact": "Unable to fetch cat fact at this time."
}
```
This is normal fallback behavior.

### Build Errors
Run:
```powershell
dotnet restore
dotnet build
```

## 📚 More Information

- **Full Documentation**: See `README.md`
- **Implementation Details**: See `IMPLEMENTATION_SUMMARY.md`
- **API Testing**: Use `test-api.http` file with REST Client extension

## 🎓 API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/me` | Returns profile with cat fact |
| GET | `/swagger` | Interactive API documentation |

## 💡 Tips

1. Use Swagger UI for interactive testing
2. Check application logs for debugging
3. Modify `appsettings.json` to customize your profile
4. Press `Ctrl+C` to stop the application

## 🔧 Application Management

### Easy Management (Recommended)

Use the management script:

```powershell
# Check if app is running
.\manage-app.ps1 status

# Start the app
.\manage-app.ps1 start

# Stop the app
.\manage-app.ps1 stop

# Restart the app
.\manage-app.ps1 restart
```

### Manual Management

**If you get a "file is locked" error when building:**

1. Find the process:
```powershell
Get-Process | Where-Object {$_.ProcessName -like "*Dynamic Profile Endpoint*"}
```

2. Stop it (replace XXXX with the process ID shown):
```powershell
Stop-Process -Id XXXX -Force
```

3. Now you can build/run again:
```powershell
dotnet build
dotnet run
```

---

**That's it!** You now have a working RESTful API endpoint that integrates with an external API and returns dynamic data. 🎉

