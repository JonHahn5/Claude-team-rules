# Database Access (Spring Boot)

Spring Boot applications must query the database through Hibernate, using Spring Data JPA, so that every query uses bound parameters and is protected against SQL injection.

## How to query
- Map tables to JPA entities and access them through Spring Data JPA repositories (`JpaRepository`).
- Prefer, in this order:
  1. Built-in repository methods (`findById`, `save`, `deleteById`) and derived query methods (for example, `findByEmailAndActiveTrue`).
  2. `@Query` with JPQL and named parameters (`:email` with `@Param("email")`).
  3. The JPA Criteria API or Spring Data `Specification` for queries built from optional filters.
- Use native SQL (`@Query(nativeQuery = true)`) only when JPQL can't express the query, and still use bound parameters.
- Do not use plain JDBC, `JdbcTemplate`, or `Statement` for application queries.

## Never build queries from strings
Hibernate only protects against SQL injection when values are passed as parameters. Building a query string from input removes that protection.
- Never concatenate or format user input, or any other variable, into JPQL, HQL, or SQL (no `"... WHERE name = '" + name + "'"`, `String.format`, or text blocks with inserted values).
- Column names, sort fields, and sort directions can't be bound as parameters. When they come from a request, check them against a fixed list of allowed values, or use Spring Data's `Sort` and `Pageable` with that list.
- Treat every value from requests, files, headers, and other systems as untrusted, even after validation.

## Audit fields
Every database table gets these four audit columns by default:

| Column | Java field | Type | Set when |
|--------|------------|------|----------|
| `created_by` | `createdBy` | `String` | Insert |
| `created_at` | `createdAt` | `Instant` (`timestamptz`) | Insert |
| `updated_by` | `updatedBy` | `String` | Insert and every update |
| `updated_at` | `updatedAt` | `Instant` (`timestamptz`) | Insert and every update |

- Put the fields in one `@MappedSuperclass` (for example, `AuditableEntity`) that every entity extends, using Spring Data JPA auditing: `@EnableJpaAuditing`, `@EntityListeners(AuditingEntityListener.class)`, `@CreatedBy`, `@CreatedDate`, `@LastModifiedBy`, and `@LastModifiedDate`.
- Provide an `AuditorAware<String>` bean that returns the signed-in user's ID from the JWT, or `"system"` for scheduled jobs and other work with no user.
- Provide a `DateTimeProvider` bean that returns the current time truncated to microseconds (`Instant.now().truncatedTo(ChronoUnit.MICROS)`). PostgreSQL stores microseconds, so this keeps the value in memory identical to the stored value, which the stale-data check depends on.
- Only the server sets audit fields. Never copy them from a request into an entity.
- Mark `created_by` and `created_at` as `updatable = false`.

## Rejecting stale updates
Every update must prove it was made against the latest version of the record, using `updatedAt`:
1. Every DTO sent to the UI includes the record's `updatedAt`, and every update request sends it back unchanged.
2. The service loads the record with a row lock inside the `@Transactional` update method (a repository method with `@Lock(LockModeType.PESSIMISTIC_WRITE)`), so no other update can slip in between the check and the save.
3. The validator compares the request's `updatedAt` with the stored `updatedAt`. If they differ, or the request has none, it throws a `StaleDataException`.
4. The `@RestControllerAdvice` turns `StaleDataException` into HTTP 409 Conflict with a clear message, for example: "This record was changed by someone else after you opened it. Refresh to load the latest data, then make your changes again."
5. Deletes follow the same check.

## Schema changes
- Do not use `spring.jpa.hibernate.ddl-auto=update` or `create` outside local development. Use `validate` or `none` in shared, test, and production environments.
