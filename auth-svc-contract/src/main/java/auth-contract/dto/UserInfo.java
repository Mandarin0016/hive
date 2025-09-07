package app.dto;

public record UserInfo(
    Long id,
    String email,
    String firstName,
    String lastName
) {}