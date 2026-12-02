# Tech Stack

- Whenever you create a program or application, use Angular for the frontend and Java with Spring Boot for the backend.
- Use Maven as the build tool for Spring Boot projects, and include the Maven wrapper (`mvnw`) so everyone builds with the same Maven version. Use Gradle only in existing projects that already use it, or if the user asks.
- Whenever an application needs a database, default to PostgreSQL. Use a different database only if the user asks for one.
- Use the latest stable versions of Java, Spring Boot, Angular, and PostgreSQL (no betas, release candidates, or early-access builds).
- Do not use experimental, preview, or incubating features (for example, Java `--enable-preview` or Angular developer-preview APIs).
