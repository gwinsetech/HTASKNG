# Project Structure - Dynamic Profile Endpoint

## 📁 Directory Layout

```
Dynamic Profile Endpoint/
│
├── 📄 Program.cs                      # Application entry point & service configuration
├── 📄 appsettings.json                # Production configuration
├── 📄 appsettings.Development.json    # Development configuration
├── 📄 Dynamic Profile Endpoint.csproj # Project file
│
├── 📂 Controllers/
│   └── 📄 ProfileController.cs        # Main API controller (GET /me endpoint)
│
├── 📂 Models/
│   ├── 📄 ProfileResponse.cs          # Response model for /me endpoint
│   └── 📄 CatFactResponse.cs          # Model for Cat Facts API response
│
├── 📂 Services/
│   ├── 📄 ICatFactService.cs          # Service interface
│   └── 📄 CatFactService.cs           # Cat Facts API integration service
│
├── 📂 Properties/
│   └── 📄 launchSettings.json         # Launch configuration (ports, environment)
│
├── 📂 bin/                             # Build output (generated)
├── 📂 obj/                             # Intermediate build files (generated)
│
├── 📄 README.md                        # Comprehensive documentation
├── 📄 QUICK_START.md                   # Quick start guide
├── 📄 IMPLEMENTATION_SUMMARY.md        # Implementation details & test results
├── 📄 PROJECT_STRUCTURE.md             # This file
├── 📄 test-api.http                    # HTTP test requests
└── 📄 test-endpoint.ps1                # PowerShell test script
```

## 🎯 File Descriptions

### Core Application Files

**Program.cs**
- Configures dependency injection
- Registers HttpClient for CatFactService
- Sets up CORS policy
- Configures Swagger/OpenAPI
- Defines middleware pipeline

**appsettings.json / appsettings.Development.json**
- User profile configuration (email, name, stack)
- Logging configuration
- Environment-specific settings

### Controllers

**ProfileController.cs**
- Handles GET /me endpoint
- Injects CatFactService and IConfiguration
- Returns ProfileResponse JSON
- Implements error handling
- Includes API documentation attributes

### Models

**ProfileResponse.cs**
- Defines response structure:
  - status (string)
  - user (UserInfo object)
  - timestamp (string)
  - fact (string)

**CatFactResponse.cs**
- Maps Cat Facts API response
- Used for JSON deserialization

### Services

**ICatFactService.cs**
- Defines service contract
- Method: `Task<string> GetCatFactAsync()`

**CatFactService.cs**
- Implements external API calls
- 5-second timeout
- Error handling with fallback
- Logging integration

## 🔄 Request Flow

```
1. HTTP GET /me
        ↓
2. ProfileController.GetProfile()
        ↓
3. Fetch cat fact → CatFactService.GetCatFactAsync()
        ↓
4. External API call → https://catfact.ninja/fact
        ↓
5. Get user config → IConfiguration["UserProfile:*"]
        ↓
6. Generate timestamp → DateTime.UtcNow
        ↓
7. Build ProfileResponse
        ↓
8. Return JSON (200 OK)
```

## 🛠️ Technologies Used

| Technology | Purpose |
|------------|---------|
| ASP.NET Core 8.0 | Web API framework |
| C# 12 | Programming language |
| HttpClient | External API calls |
| Dependency Injection | Service management |
| IConfiguration | Configuration management |
| ILogger | Logging infrastructure |
| Swagger/OpenAPI | API documentation |
| JSON Serialization | Response formatting |

## 🔌 Dependencies

All dependencies are included in .NET 8.0 SDK:
- Microsoft.AspNetCore.OpenApi
- Swashbuckle.AspNetCore (Swagger)
- System.Net.Http.Json
- Microsoft.Extensions.*

No additional NuGet packages required.

## 🎨 Design Patterns

1. **Dependency Injection** - Services injected into controllers
2. **Repository Pattern** - CatFactService encapsulates external API
3. **Interface Segregation** - ICatFactService defines contract
4. **Single Responsibility** - Each class has one clear purpose
5. **Async/Await** - All I/O operations are asynchronous

## 📝 Configuration

### User Profile Settings

Location: `appsettings.json`
```json
"UserProfile": {
  "Email": "your.email@example.com",
  "Name": "Your Full Name",
  "Stack": ".NET 8.0/ASP.NET Core"
}
```

### Port Configuration

Location: `Properties/launchSettings.json`
- HTTP: Port 5235
- HTTPS: Port 7231

### CORS Configuration

Location: `Program.cs`
- Policy: "AllowAll"
- Configurable for production use

## 🧪 Testing Files

**test-api.http**
- REST Client extension format
- Multiple test scenarios
- HTTP and HTTPS examples

**test-endpoint.ps1**
- PowerShell test script
- Automated verification
- Color-coded output

## 📚 Documentation Files

**README.md**
- Complete project documentation
- Setup instructions
- API reference
- Troubleshooting guide

**QUICK_START.md**
- 3-step getting started guide
- Quick testing instructions
- Common issues

**IMPLEMENTATION_SUMMARY.md**
- Requirements checklist
- Test results
- Acceptance criteria validation

**PROJECT_STRUCTURE.md**
- This file
- Project organization
- File descriptions

## 🚀 Build & Run

```powershell
# Restore dependencies
dotnet restore

# Build project
dotnet build

# Run application
dotnet run

# Publish for deployment
dotnet publish -c Release
```

## 📊 Code Statistics

- **Controllers**: 1 file (~80 lines)
- **Services**: 2 files (~60 lines)
- **Models**: 2 files (~25 lines)
- **Configuration**: 1 file (~10 lines)
- **Total C# Code**: ~175 lines (excluding comments)

## 🎯 Key Features

✅ Clean Architecture
✅ Dependency Injection
✅ Error Handling
✅ Logging
✅ CORS Support
✅ Swagger Documentation
✅ Configuration Management
✅ Async/Await
✅ ISO 8601 Timestamps
✅ External API Integration

---

This structure follows ASP.NET Core best practices and provides a solid foundation for a RESTful API service.

