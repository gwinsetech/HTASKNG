namespace Dynamic_Profile_Endpoint.Models
{
    public class ProfileResponse
    {
        public string Status { get; set; } = "success";
        public UserInfo User { get; set; } = new UserInfo();
        public string Timestamp { get; set; } = string.Empty;
        public string Fact { get; set; } = string.Empty;
    }

    public class UserInfo
    {
        public string Email { get; set; } = string.Empty;
        public string Name { get; set; } = string.Empty;
        public string Stack { get; set; } = string.Empty;
    }
}

