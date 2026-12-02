# Angular

Every Angular application must use the modern, signal-based approach below. All of these APIs are stable in Angular v22 and later.

## Component architecture (dumb components)
Keep all logic together in stores and services, and keep components dumb.

| Kind | Where | What it does |
|------|-------|--------------|
| Dumb (presentational) component | Most components: cards, lists, tables, form sections, dialogs | Displays data from `input()` and reports user actions through `output()`. Nothing else. |
| Container (smart) component | One per page or route | Injects the feature's store, passes its signals down to dumb components as inputs, and calls store methods when dumb components emit outputs. No business logic of its own. |
| Store or service | Signal Store (or a service for simple cases) | Holds all business logic, state, data loading, and calls to the backend. |

Dumb components:
- Never inject stores, services, `HttpClient`, or the router, and never create resources.
- Get all data through `input()` and send every user action out through `output()` (or `model()` for two-way bindings).
- May hold purely visual state, such as whether a panel is expanded, in a local signal.
- Are reusable and can be tested by setting inputs and checking outputs.

Container components:
- Only connect the store to dumb components: read signals, pass them as inputs, and call store methods from output handlers.
- Contain no calculations, conditionals for business rules, or data transformations. Move those into the store with `withComputed` or `withMethods`.

## Change detection
- **Zoneless:** use zoneless change detection. Do not include `zone.js` in the build or polyfills, and use `provideZonelessChangeDetection()` if the Angular version does not make it the default.
- **OnPush:** set `changeDetection: ChangeDetectionStrategy.OnPush` explicitly on every component, even where it is the default, so the intent is clear.

## State with signals
- Hold component and service state in signals: `signal()` for writable state, `computed()` for derived values, and `linkedSignal()` for state that resets when its source changes.
- Use signal-based component APIs: `input()`, `output()`, `model()`, `viewChild()`, and `contentChild()` instead of the `@Input`, `@Output`, and `@ViewChild` decorators.
- Use `effect()` only for side effects outside Angular (for example, logging or browser APIs), never to copy one signal into another.

## State management (when to use NgRx)
Pick the simplest option that fits:
- **Purely visual state in one component** (an open panel or selected tab): a plain signal in that component. No NgRx.
- **Everything else: shared state, data from the server, or anything with business logic** (a shopping cart, a filtered and sorted list, a multi-step workflow): an NgRx Signal Store (`signalStore` from `@ngrx/signals`).
  - Provide it at the route or feature component when only that feature uses it.
  - Use `providedIn: 'root'` only for state the whole app needs, such as the signed-in user or app settings.
- **Inside a Signal Store:**
  - Define state with `withState`, derived values with `withComputed`, and actions with `withMethods`.
  - Change state only through the store's own methods using `patchState`. Components call methods and never change store state directly.
  - Use `withEntities` (`@ngrx/signals/entities`) for collections of records with IDs.
  - Keep loading server data with the Resource API (see "Loading data"). Use `rxMethod` only when a flow needs RxJS operators such as debouncing or cancelling earlier requests.
- **Classic NgRx Store** (`@ngrx/store`, `@ngrx/effects`): only in existing projects that already use it, or when the user asks for it. Don't add it to new apps, and don't mix it with Signal Store for the same state.

## Forms
- Build forms with Signal Forms (`@angular/forms/signals`). Do not use Reactive Forms or template-driven forms in new code.
- Define validation in the form schema in TypeScript, not with template attributes.

## Loading data
- Create resources in stores or services, never in components (see "Component architecture").
- Load data with the Resource API: `httpResource()` for HTTP requests, `resource()` for other promise-based sources, and `rxResource()` when the source is an Observable.
- Expose the resource's `value()`, `isLoading()`, and `error()` from the store, and pass them down to dumb components, instead of managing loading and error flags by hand.
- Use resources for reading data only. Send creates, updates, and deletes through `HttpClient` directly, then call `reload()` on the affected resource.

## Action buttons and loading overlays
Every app must protect against double clicks and show a loading overlay while the user waits on a backend call.

**Double-click protection**
- Every action button (save, submit, delete, pay, send, and similar) is disabled from the moment it's clicked until the call finishes, whether it succeeds or fails.
- Also guard in the store: an action method ignores repeat calls while the same action is already running. Don't rely on the disabled button alone.
- Track each action's status in the store as a signal (for example, `isSaving`), and pass it to dumb components as an input that sets the button's `[disabled]`.

**Loading overlays**
- Whenever the user must wait for a backend call to finish before continuing (saving, submitting, deleting, or loading a page for the first time), show a loading overlay over the affected area, or the whole page when the action affects the whole page.
- The overlay blocks clicks and typing underneath it and shows an Angular Material progress spinner (`mat-progress-spinner`). Build it as one reusable dumb component that takes an `isLoading` input.
- Background refreshes that don't block the user don't need an overlay.
- Set `aria-busy="true"` on the covered area while loading so screen readers announce it.
- Always hide the overlay and re-enable buttons when the call fails, and show the error message.

## Stale data on updates
- Keep each record's `updatedAt` value exactly as the server sent it, and send it back unchanged with every update or delete (`database-access.md`).
- When the server responds with HTTP 409 Conflict, do not retry and do not discard what the user typed. Show the server's message in an Angular Material dialog with a **Refresh** button that reloads the record from the server, so the user can review the latest data before submitting again.

## UI components
- When the app needs common UI components (buttons, inputs, dialogs, tables, menus, date pickers, and similar), prefer Angular Material over other component libraries or building them from scratch.
- When a component needs behavior without Material's styling, use the Angular CDK (`@angular/cdk`).
- Use a different library only if Angular Material has no suitable component, and explain why.
- Angular Material and the Angular CDK are preapproved (`dependencies-and-licensing.md`): add them without asking (for example, with `ng add @angular/material`).

## Version check
If a project is on an Angular version where any of these APIs is not yet stable, do not use the experimental version. Tell the user which feature is affected and recommend upgrading to the latest stable Angular (`tech-stack.md`).
