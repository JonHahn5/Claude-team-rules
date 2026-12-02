# Secrets & Credentials

There are two kinds of secrets, and each has one place it belongs:
- **Application secrets** (API keys, database passwords, JWT signing keys, OAuth client secrets) live in secrets files on the computer that runs the application.
- **Personal logins** (the user's own usernames and passwords) live in Windows Credential Manager.

## Rules for both
- Never read, open, use, or access any secret, secrets file, keystore, or stored credential. Never print secret values in the chat.
- Never ask the user to paste a secret or password into the chat.
- Never commit secrets or secrets files to git.

## Application secrets
- Never create, fill in, or edit a secrets file yourself. Instead, give the user clear, numbered steps to create it, including:
  1. The exact file name and where it goes (outside the source tree where possible).
  2. Every key name the application expects, with a placeholder value such as `<your-database-password>`.
  3. How to keep it out of git (for example, adding it to `.gitignore`).
  4. How to restrict the file so only the user running the application can read it.
- Write application code that loads secrets from that file (for example, with Spring Boot's `spring.config.import`). Never hardcode secrets in source code or committed config.
- Commit a template with placeholder values only (for example, `secrets.example.properties`) so others know which keys are needed.
- When a change adds, renames, or removes a secret, tell the user exactly how to update their secrets file.
- Include maintenance steps when relevant: how to rotate a secret, and how to update the file on each computer that runs the application.

## Personal logins
- Store personal logins in Windows Credential Manager, never in files or source code.
- Whenever you need the user to provide a login, give exact steps to save it in Credential Manager, using the specific target name expected:
  1. Open the Start menu, type **Credential Manager**, and open it.
  2. Select **Windows Credentials**, then **Add a generic credential**.
  3. Enter the internet or network address (the target name, for example `MyApp/GitHub`), the user name, and the password, then select **OK**.
