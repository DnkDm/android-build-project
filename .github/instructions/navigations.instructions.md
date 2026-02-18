---
applyTo: '**'
---
# Flutter Project Rule (This project only)

This Flutter project MUST use `go_router` for all navigation.

## Allowed navigation API (ONLY)
Use ONLY these calls:
- `GoRouter.of(context).pushNamed(routeName, ...)`
- `GoRouter.of(context).goNamed(routeName, ...)` (only when you must replace the current route)
- `GoRouter.of(context).pop()`

## Forbidden navigation API
Do NOT use any of the following:
- `Navigator.push`, `Navigator.pop`, `Navigator.pushReplacement`, `Navigator.pushNamed`, etc.
- `MaterialPageRoute`, `CupertinoPageRoute`
- any Navigator 1.0 routing (`routes:`, `onGenerateRoute`, `Navigator 2.0` manual setup)
- path-based navigation like `context.go('/path')` or `context.push('/path')`
- `context.pushNamed(...)` / `context.goNamed(...)` (use `GoRouter.of(context)...` instead)

## Routing structure
- All routes MUST be declared and maintained inside: `/lib/routes/`
- When creating a new page or feature:
  1. Create/update route files inside `/lib/routes/`
  2. Register the route in the main `GoRouter` configuration
  3. Navigate using: `GoRouter.of(context).pushNamed('routeName')`

## Route requirements
Each route must have:
- a unique `name`
- a clear `path`
- a `builder` / `pageBuilder`

## Refactoring rule
If any existing code uses `Navigator.*` or non-named routing, it MUST be refactored to `GoRouter.of(context).pushNamed(...)` (or `goNamed` only when replacing is required).
