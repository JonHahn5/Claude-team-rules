# Java

## Architecture
Java applications follow this layered pattern:

```
Controller -> Service -> Validator | Helper | Repository | Client
```

| Layer | Name ends in | Responsibility |
|-------|--------------|----------------|
| Controller | `Controller` | Dumb. Receives the request, passes it to one service method, and returns the result. No logic, no conditionals, no data mapping, no validation. Only routing annotations such as `@PostMapping` and `@RequestBody`. |
| Service | `Service` | Collects the data needed (from repositories and clients), passes it to a validator, then to a helper for business logic, then saves or returns the result. Owns transactions (`@Transactional`). Coordinates; does not hold business rules itself. |
| Validator | `Validator` | Checks input with plain validation methods and reports clear error messages (see "Validation"). Works only on the data it is given and never calls other layers. |
| Helper | `Helper` | Holds the business logic: rules, calculations, decisions, and mapping between entities and DTOs. Works only on the data it is given and never calls other helpers, repositories, clients, or services. |
| Repository | `Repository` | Database access only, through Spring Data JPA (`database-access.md`). |
| Client | `Client` | Outbound HTTP calls to other systems, using Spring's `RestClient`. One client per external system. |

A typical request flows like this:
1. The controller calls `orderService.placeOrder(request)`.
2. The service loads the customer from `CustomerRepository` and stock levels from `InventoryClient`.
3. The service calls `orderValidator.validate(request, customer, stock)`, which throws a `ValidationException` listing every problem if the request is invalid.
4. The service calls `orderHelper.buildOrder(request, customer, stock)`, which applies the business rules and returns the order.
5. The service saves the order through `OrderRepository` and returns a DTO created by the helper.

Rules:
- Calls only ever go down the chain, never up or sideways, so there are no circular dependencies:
  - Controllers call only services. They never call helpers, repositories, or clients.
  - Services never call other services. If two services need the same logic, move it into a helper that both services call.
  - Validators and helpers never call any other class in these layers: not each other, not other validators or helpers, and not services, repositories, or clients. If two helpers need the same logic, the service calls both, or the shared logic moves into a small helper that the service calls.
  - Repositories and clients never call any other layer.
- Controllers accept and return DTOs, never JPA entities.

## Validation
Always validate with validator methods, never with annotations, so every error has a clear message.
- Do not use Bean Validation annotations (`@Valid`, `@Validated`, `@NotNull`, `@NotBlank`, `@Size`, `@Email`, `@Pattern`, and similar) on DTOs, controllers, or method parameters.
- Put each feature's checks in a `Validator` class (for example, `OrderValidator`) with plain methods. The service calls it before any helper.
- Check everything and collect all problems before failing, so the user sees every issue at once rather than one at a time.
- Each error says which field is wrong and how to fix it, in plain language. For example: `"email: Enter a valid email address, such as name@example.com."` Not: `"must match pattern"` or `"invalid input"`.
- When a check needs stored data (for example, "this email is already registered"), the service loads that data and passes it to the validator.
- Throw one `ValidationException` that holds the list of errors. A single `@RestControllerAdvice` class turns it into an HTTP 400 response with a consistent JSON body listing each field and message.
- Use the string and collection checks below (`StringUtils`, `CollectionUtils`) inside validators.

## Streams
- Use the Stream API whenever it can do the job: filtering, mapping, sorting, grouping, searching, and collecting collections.
- Use a plain loop only when a stream can't do it cleanly, for example when the body throws a checked exception or must update variables outside the loop.

## String and collection checks
Use Apache Commons utilities for all string and collection checks:
- Strings: `StringUtils` from Apache Commons Lang (`org.apache.commons.lang3.StringUtils`).
- Collections: `CollectionUtils` from Apache Commons Collections (`org.apache.commons.collections4.CollectionUtils`).
- Maps: `MapUtils` from Apache Commons Collections (`org.apache.commons.collections4.MapUtils`).

Never check a string, collection, or map with a plain null check or `isEmpty()` call:

| Instead of | Use |
|------------|-----|
| `str != null && !str.isEmpty()` or `!str.isBlank()` | `StringUtils.isNotBlank(str)` |
| `str == null \|\| str.isEmpty()` or `str.isBlank()` | `StringUtils.isBlank(str)` |
| `list != null && !list.isEmpty()` | `CollectionUtils.isNotEmpty(list)` |
| `list == null \|\| list.isEmpty()` | `CollectionUtils.isEmpty(list)` |
| `map != null && !map.isEmpty()` | `MapUtils.isNotEmpty(map)` |
| `map == null \|\| map.isEmpty()` | `MapUtils.isEmpty(map)` |

Use other `StringUtils` helpers (for example, `equals`, `defaultIfBlank`, `trimToEmpty`) instead of writing your own null-safe string logic.

Note: Spring also has classes named `StringUtils` and `CollectionUtils`, but they don't have these methods. Always import the Apache Commons versions above.
