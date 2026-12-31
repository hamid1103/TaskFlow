namespace TaskFlowBackend.Models;

//`required` marks both fields as required in the OpenAPI spec (non-nullable in the generated Dart client)
public class TokenResponse
{
    public required string AccessToken { get; set; }
    public required string RefreshToken { get; set; }
}
