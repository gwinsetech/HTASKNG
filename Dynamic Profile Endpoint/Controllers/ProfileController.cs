using Dynamic_Profile_Endpoint.Models;
using Dynamic_Profile_Endpoint.Services;
using Microsoft.AspNetCore.Mvc;

namespace Dynamic_Profile_Endpoint.Controllers
{
    [ApiController]
    [Route("[controller]")]
    public class ProfileController : ControllerBase
    {
        private readonly ICatFactService _catFactService;
        private readonly ILogger<ProfileController> _logger;
        private readonly IConfiguration _configuration;

        public ProfileController(
            ICatFactService catFactService,
            ILogger<ProfileController> logger,
            IConfiguration configuration)
        {
            _catFactService = catFactService;
            _logger = logger;
            _configuration = configuration;
        }

        /// <summary>
        /// GET /me endpoint that returns user profile with dynamic cat fact
        /// </summary>
        /// <returns>Profile response with user info, timestamp, and cat fact</returns>
        [HttpGet("/me")]
        [Produces("application/json")]
        [ProducesResponseType(typeof(ProfileResponse), StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status500InternalServerError)]
        public async Task<IActionResult> GetProfile()
        {
            try
            {
                _logger.LogInformation("GET /me endpoint called");

                // Fetch cat fact asynchronously
                var catFact = await _catFactService.GetCatFactAsync();

                // Build response
                var response = new ProfileResponse
                {
                    Status = "success",
                    User = new UserInfo
                    {
                        Email = _configuration["UserProfile:Email"] ?? "user@example.com",
                        Name = _configuration["UserProfile:Name"] ?? "John Doe",
                        Stack = _configuration["UserProfile:Stack"] ?? ".NET 8.0/ASP.NET Core"
                    },
                    Timestamp = DateTime.UtcNow.ToString("yyyy-MM-ddTHH:mm:ss.fffZ"),
                    Fact = catFact
                };

                return Ok(response);
            }
            catch (Exception ex)
            {
                _logger.LogError(ex, "Error processing /me request");
                return StatusCode(500, new
                {
                    status = "error",
                    message = "An error occurred while processing your request"
                });
            }
        }
    }
}

