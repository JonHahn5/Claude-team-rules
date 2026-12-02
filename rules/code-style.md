# Code Style

- Match the existing style and conventions of the file/project you are editing.
- Prefer clear names over comments. Only add a comment when something is not obvious from the code itself.
- Comments must describe the code as it is now. Never mention removed code, past versions, or what was changed (no "removed X", "now uses Y", "changed from Z").
- Keep every comment to at most 2 lines.
- Add or update tests alongside behavior changes.

## Size limits (all languages)
- **Methods and functions:** at most 7 parameters. If more are needed, group related values into a parameter object (for example, a Java `record` or a TypeScript interface).
- **Files:** at most 500 lines. Before a file passes 500 lines, split it by responsibility (for example, into separate helpers, services, or components).
- Generated files (lock files, build output, generated API clients) are exempt.
