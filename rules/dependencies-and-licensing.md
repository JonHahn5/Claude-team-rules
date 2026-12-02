# Dependencies & Licensing

## Preapproved: the team tech stack
Anything that is part of the team tech stack (`tech-stack.md`) is preapproved. Download, install, or add it without asking, as long as it comes from the official source and is the latest stable version.

**Tools and runtimes**
- Java: the latest stable OpenJDK build (for example, Eclipse Temurin).
- Maven and the Maven wrapper (`mvnw`). Gradle only for projects that already use it.
- Node.js (latest LTS) and npm, as required by Angular.
- The Angular CLI (`@angular/cli`).
- PostgreSQL server and its command-line tools (`psql`).

**Java libraries**
- Spring Boot and its official starters (any `org.springframework.boot:spring-boot-starter-*`), including:
  - Web and testing starters.
  - Spring Data JPA (includes Hibernate).
  - Spring Security, OAuth 2.0 resource server (JWT), and OAuth 2.0 client (Google sign-in).
- Other official Spring projects under `org.springframework` that the stack needs.
- The PostgreSQL JDBC driver (`org.postgresql:postgresql`).
- Apache Commons Lang (`org.apache.commons:commons-lang3`) and Apache Commons Collections (`org.apache.commons:commons-collections4`).

**Angular libraries**
- All official Angular packages (any package under `@angular/`), including Angular Material and the Angular CDK.
- NgRx and all of its official libraries (any package under `@ngrx/`).
- Anything the Angular CLI or Spring Initializr adds by default when creating a new project.

## Everything else needs approval
- Ask the user before adding any other dependency (for example, a new entry in `pom.xml` or `package.json`) or installing any other tool. Say what it is, why it's needed, and whether a preapproved option could do the job instead.
- Installing dependencies the project already declares (such as `npm install` or `mvn install`) does not need approval.

## Licensing
- Do not use copyrighted code as a reference or copy it into the project. Write original code, or use code only from sources whose license clearly allows it.
