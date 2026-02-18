---
applyTo: '**'
---

# Folder Rule: No files in lib/helpers

## STRICT RULE: NO NEW FILES IN lib/helpers
- **DO NOT create, modify, or add ANY new files inside:**
  **`/lib/helpers/`**
- **This folder is READ-ONLY for new files**
- **Existing files in `/lib/helpers/` should NOT be modified UNLESS user explicitly requests it**

## Exception: Explicit User Requests
- **ONLY when user explicitly says to modify/change something in helpers** (e.g., "change custom button in helpers", "update helpers/custom_button.dart", "modify file in helpers")
- If user explicitly mentions helpers folder or a specific file in helpers, then modifications are allowed
- Otherwise, ALWAYS avoid creating or modifying files in helpers

## Where new files ARE allowed
- Routing & navigation: `/lib/routers/` or `/lib/routes/`
- Feature-related code: `/lib/features/`
- Pages/Screens: `/lib/pages/`
- Widgets: `/lib/widgets/`
- Other project-defined folders (but NEVER `/lib/helpers/` unless explicitly requested)

## What is forbidden in /lib/helpers/
Do NOT place:
- Routing or navigation logic
- Pages, screens, or UI widgets
- Utility classes or shared logic
- Custom loaders, buttons, or any new widgets
- Any newly created files of ANY type
- Any modifications to existing files UNLESS user explicitly requests it

## Enforcement
If a task requires a new file:
- Choose an appropriate folder (e.g. `/lib/routers/`, `/lib/pages/`, `/lib/features/`, `/lib/widgets/`)
- **NEVER create anything in `/lib/helpers/`, even if it seems convenient**
- **UNLESS user explicitly says to create/modify something in helpers**
- If a helper-like file is needed, create it in `/lib/features/` or another appropriate location
