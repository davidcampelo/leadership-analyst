# Creation, Lifecycle, and Null Behavior

## Factory

Move creation behind a function or object when clients should not know concrete types, construction is complex, lifecycle policy is centralized, or a dependency direction must be inverted. Factories are also useful test substitution points. Keep construction explicit at a composition boundary when a direct constructor is sufficient.

## Singleton

Restrict a class to one instance and provide global access. The apparent convenience carries costs: hidden dependencies, shared mutable state, test interference, initialization order, concurrency hazards, and inability to represent multiple contexts. Use only when singularity is a true process-level invariant and make lifecycle and thread safety explicit. Prefer dependency injection for access.

## Monostate

Allow multiple object instances that share static state, giving ordinary-looking references with global behavior. It can preserve polymorphic syntax but retains most Singleton risks and makes sharing less visible. Prefer explicit shared state unless compatibility constraints require this form.

Singleton controls object identity; Monostate controls shared state. Neither should be a default service-location mechanism.

## Null Object

Provide a do-nothing or neutral implementation of a contract to remove repetitive absence checks. It is appropriate only when neutral behavior is semantically valid and unsurprising. Do not use it to hide missing required data, configuration errors, or failures. Option, Result, nullable types, or explicit errors are clearer when absence must affect control flow.

## Choosing Among Them

- Use a factory to hide selection or construction, not to imply global lifetime.
- Let the composition root own service lifetime and inject dependencies.
- Use a null object for valid neutral behavior, not as a substitute for error handling.
- Make global state observable and resettable in tests if legacy constraints prevent removal.