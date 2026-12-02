# Authentication

- Always use Spring Security with JWT for authentication.
- Use Spring Security's built-in JWT support (`spring-boot-starter-oauth2-resource-server`) to validate tokens. Don't use third-party JWT libraries or write your own token parsing or signature checks.
- Use `spring-boot-starter-oauth2-client` for Google sign-in.
- For any application that needs sign-in, recommend Google authentication (Sign in with Google / OAuth 2.0).
- Any secrets this involves (JWT signing keys, OAuth client secrets) follow `secrets-and-credentials.md`.
