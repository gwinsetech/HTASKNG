# Dynamic Profile Endpoint API

A RESTful API endpoint that returns user profile information along with dynamic cat facts from an external API.

## 🎯 Overview

This project implements a simple GET endpoint at `/me` that demonstrates:
- RESTful API design
- Third-party API integration
- Dynamic data fetching
- Proper error handling
- JSON response formatting

## 🚀 Getting Started

### Prerequisites

- .NET 8.0 SDK or later
- Visual Studio 2022 or VS Code (optional)

### Configuration

Before running the application, update the user profile information in `appsettings.json`:

```json
{
  "UserProfile": {
    "Email": "your.email@example.com",
    "Name": "Your Full Name",
    "Stack": ".NET 8.0/ASP.NET Core"
  }
}
```

### Running the Application

1. Navigate to the project directory:
   ```powershell
   cd "C:\Program Files\MS\CORES\HTASKNG\HTASKNG\Dynamic Profile Endpoint"
   ```

2. Restore dependencies:
   ```powershell
   dotnet restore
   ```

3. Run the application:
   ```powershell
   dotnet run
   ```

4. The API will be available at:
   - HTTP: `http://localhost:5235`
   - HTTPS: `https://localhost:7231`

## 📡 API Endpoint

### GET /me

Returns user profile information with a dynamic cat fact.

**Response Structure:**

```json
{
  "status": "success",
  "user": {
    "email": "your.email@example.com",
    "name": "Your Full Name",
    "stack": ".NET 8.0/ASP.NET Core"
  },
  "timestamp": "2025-10-22T12:34:56.789Z",
  "fact": "A cat's nose is as unique as a human's fingerprint."
}
```

**Field Descriptions:**

- `status` (string): Always returns "success"
- `user` (object): Contains user profile information
  - `email` (string): User's email address
  - `name` (string): User's full name
  - `stack` (string): Backend technology stack
- `timestamp` (string): Current UTC time in ISO 8601 format
- `fact` (string): Random cat fact from Cat Facts API

**Example Request:**

```bash
curl -X GET http://localhost:5235/me
```

**Example Response:**

```json
{
  "status": "success",
  "user": {
    "email": "john.doe@example.com",
    "name": "John Doe",
    "stack": ".NET 8.0/ASP.NET Core"
  },
  "timestamp": "2025-10-22T14:30:45.123Z",
  "fact": "Cats spend 70% of their lives sleeping."
}
```

## 🏗️ Architecture

### Project Structure

```
Dynamic Profile Endpoint/
├── Controllers/
│   └── ProfileController.cs      # Main API controller
├── Models/
│   ├── ProfileResponse.cs        # Response model
│   └── CatFactResponse.cs        # Cat Facts API model
├── Services/
│   ├── ICatFactService.cs        # Service interface
│   └── CatFactService.cs         # Cat Facts API integration
├── Program.cs                     # Application entry point
└── appsettings.json              # Configuration
```

### Key Components

1. **ProfileController**: Handles the GET /me endpoint
2. **CatFactService**: Manages external API calls to Cat Facts API
3. **ProfileResponse Models**: Define the JSON response structure
4. **HttpClient Integration**: Configured with dependency injection

## 🔧 Features

### ✅ Core Requirements

- ✅ GET endpoint at `/me`
- ✅ Returns JSON with `Content-Type: application/json`
- ✅ Integrates with Cat Facts API (`https://catfact.ninja/fact`)
- ✅ Returns proper response structure with all required fields
- ✅ Dynamic UTC timestamp in ISO 8601 format
- ✅ Fetches new cat fact on every request (no caching)
- ✅ HTTP 200 OK status on success

### 🛡️ Error Handling

- Graceful handling of external API failures
- Fallback message when Cat Facts API is unavailable
- 5-second timeout for external API calls
- Network error handling
- Comprehensive logging for debugging

### 🎨 Best Practices

- ✅ Dependency injection for services
- ✅ Interface-based design
- ✅ CORS headers included
- ✅ Configuration via appsettings.json
- ✅ Structured logging
- ✅ Async/await patterns
- ✅ Proper HTTP status codes
- ✅ Swagger/OpenAPI documentation

## 🧪 Testing

### Manual Testing

1. Start the application
2. Open a browser or API client (Postman, Thunder Client, etc.)
3. Send a GET request to: `http://localhost:5000/me`
4. Verify the response matches the expected structure
5. Send multiple requests to confirm dynamic timestamp and cat facts

### Using Swagger UI

When running in Development mode, access Swagger UI at:
- `https://localhost:7231/swagger`
- Or HTTP: `http://localhost:5235/swagger`

This provides an interactive API documentation and testing interface.

### Using PowerShell

```powershell
Invoke-RestMethod -Uri "http://localhost:5235/me" -Method Get | ConvertTo-Json
```

### Using curl

```bash
curl http://localhost:5235/me
```

## 🔒 Security Considerations

- CORS is currently set to allow all origins (suitable for development)
- For production, configure specific allowed origins in `Program.cs`
- Consider adding rate limiting for public deployments
- Use HTTPS in production environments

## 📝 Configuration Options

### appsettings.json

```json
{
  "UserProfile": {
    "Email": "your.email@example.com",
    "Name": "Your Full Name",
    "Stack": ".NET 8.0/ASP.NET Core"
  }
}
```

## 🐛 Troubleshooting

### Common Issues

1. **Port Already in Use**
   - Solution: Change the port in `Properties/launchSettings.json`

2. **Cat Facts API Timeout**
   - The service implements a fallback message
   - Check your internet connection
   - The external API may be temporarily down

3. **CORS Errors**
   - Ensure CORS is properly configured in `Program.cs`
   - Check browser console for specific CORS issues

## 📚 External Dependencies

- **Cat Facts API**: https://catfact.ninja/fact
  - No authentication required
  - Free to use
  - Returns random cat facts

## 🚀 Deployment

### Publishing the Application

```powershell
dotnet publish -c Release -o ./publish
```

### Running in Production

1. Update `appsettings.json` with production values
2. Configure proper CORS policy
3. Set environment to Production
4. Consider adding rate limiting
5. Use a reverse proxy (IIS, Nginx, etc.)

## 📄 License

This is a demonstration project for educational purposes.

## 👤 Author

Update your profile information in `appsettings.json` before running the application.

## 🎓 Learning Outcomes

This project demonstrates:
- Building RESTful APIs with ASP.NET Core
- Consuming third-party APIs
- Dependency injection patterns
- Error handling and logging
- JSON serialization/deserialization
- Async programming in C#
- Configuration management
- CORS implementation

