using Dynamic_Profile_Endpoint.Models;
using System.Text.Json;

namespace Dynamic_Profile_Endpoint.Services
{
    public class CatFactService : ICatFactService
    {
        private readonly HttpClient _httpClient;
        private readonly ILogger<CatFactService> _logger;
        private const string CAT_FACT_API_URL = "https://catfact.ninja/fact";
        private const string FALLBACK_MESSAGE = "Unable to fetch cat fact at this time.";

        public CatFactService(HttpClient httpClient, ILogger<CatFactService> logger)
        {
            _httpClient = httpClient;
            _logger = logger;
            _httpClient.Timeout = TimeSpan.FromSeconds(5); // 5-second timeout
        }

        public async Task<string> GetCatFactAsync()
        {
            try
            {
                _logger.LogInformation("Fetching cat fact from external API");
                
                var response = await _httpClient.GetAsync(CAT_FACT_API_URL);
                
                if (response.IsSuccessStatusCode)
                {
                    var content = await response.Content.ReadAsStringAsync();
                    var catFactResponse = JsonSerializer.Deserialize<CatFactResponse>(content, new JsonSerializerOptions
                    {
                        PropertyNameCaseInsensitive = true
                    });

                    if (catFactResponse != null && !string.IsNullOrEmpty(catFactResponse.Fact))
                    {
                        _logger.LogInformation("Successfully fetched cat fact");
                        return catFactResponse.Fact;
                    }
                }

                _logger.LogWarning($"Cat Facts API returned status: {response.StatusCode}");
                return FALLBACK_MESSAGE;
            }
            catch (TaskCanceledException ex)
            {
                _logger.LogError(ex, "Timeout while fetching cat fact");
                return FALLBACK_MESSAGE;
            }
            catch (HttpRequestException ex)
            {
                _logger.LogError(ex, "Network error while fetching cat fact");
                return FALLBACK_MESSAGE;
            }
            catch (Exception ex)
            {
                _logger.LogError(ex, "Unexpected error while fetching cat fact");
                return FALLBACK_MESSAGE;
            }
        }
    }
}

