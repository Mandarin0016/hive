package app.dto;


public record AuthResponse(
    String token,
    app.dto.UserInfo user
) {}