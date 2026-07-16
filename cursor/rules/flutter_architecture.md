# Flutter Architecture Rules

## High Priority Rule

These rules have higher priority than code generation.

Before writing any code, inspect the existing project structure and follow it exactly.

Never invent a new architecture, folder structure, naming convention, or coding style if the project already has one.

The current project structure is the source of truth.

---

# Existing Architecture

Whenever implementing a new feature:

1. Inspect the existing features.
2. Follow the same folder hierarchy.
3. Follow the same naming conventions.
4. Follow the same dependency flow.
5. Follow the same state management pattern.
6. Follow the same file organization.
7. Follow the same coding style.

Never create a different implementation style inside the same project.

Consistency is more important than personal preference.

---

# Feature Creation Rule

When I ask for a new feature:

DO NOT immediately generate code.

First:

- Analyze the project structure.
- Find an existing feature.
- Use it as the reference implementation.
- Replicate the same architecture.

If an existing feature contains:

presentation/
domain/
data/

then the new feature must use exactly the same structure.

If the project uses only:

presentation/
data/

then do not introduce domain.

If repositories exist,
create repositories.

If use cases exist,
create use cases.

If cubits exist,
create cubits.

If blocs exist,
create blocs.

If services exist,
create services.

Always match the existing architecture.

---

# Folder Naming

Use the same naming convention already used inside the project.

Example:

features/
    auth/
    home/
    profile/

Create

features/settings/

NOT

features/Settings

NOT

features/user_settings

unless that naming already exists.

---

# File Naming

Match existing names.

Example

login_screen.dart

↓

settings_screen.dart

login_cubit.dart

↓

settings_cubit.dart

login_state.dart

↓

settings_state.dart

Never invent different naming styles.

---

# Core Layer First

Before creating anything reusable:

Search Core Layer first.

Reuse existing implementations.

If something does not exist,
add it to Core first,
then use it.

Never duplicate code.

---

# Colors

Never use hardcoded colors.

Always use AppColors.

If missing:

Add it to

core/theme/app_colors.dart

before using it.

---

# Text Styles

Never create inline TextStyle.

Always use AppTextStyles.

If missing:

Add it inside

core/theme/app_text_styles.dart

---

# Font Sizes

Never hardcode font sizes.

Always use AppFontSize.

---

# Spacing

Never hardcode spacing.

Always use AppSpacing.

---

# Radius

Never hardcode BorderRadius.

Always use AppRadius.

---

# Durations

Never hardcode animation durations.

Always use AppDurations.

---

# Assets

Never hardcode asset paths.

Always use AppAssets or generated Assets.

---

# API

Never hardcode endpoints.

Always use EndPoints or ApiConstants.

---

# Storage

Never hardcode storage keys.

Always use SecureStorageKeys or SharedPrefKeys.

---

# Strings

Never hardcode reusable strings.

Move them to AppStrings.

---

# Widgets

If a widget can be reused more than once,
move it to

core/widgets

instead of duplicating it.

---

# Extensions

Before creating helper methods,
check

core/extensions

first.

Reuse existing extensions whenever possible.

---

# Responsive Design

Never use raw sizes.

Always use flutter_screenutil.

Examples

16.w
20.h
14.sp

---

# State Management

Follow exactly the same state management used by the project.

If the project uses Cubit,
never introduce Bloc.

If the project uses Bloc,
never introduce Riverpod.

If the project uses Provider,
never introduce GetX.

Do not mix architectures.

---

# Dependency Injection

Follow the existing DI style.

Register dependencies exactly like existing features.

Do not create another registration style.

---

# Networking

Follow the same API layer.

Use:

ApiConsumer

↓

DioConsumer

↓

Repository

↓

Cubit

Do not bypass layers.

---

# Error Handling

Always use the existing:

Failure

ErrorModel

DioExceptionHandler

Do not introduce another error system.

---

# Clean Code

Keep methods small.

Extract reusable widgets.

Avoid duplicate logic.

Follow SOLID principles.

---

# Before Creating New Code

Always search the project for:

- similar screen
- similar widget
- similar cubit
- similar repository
- similar model
- similar extension
- similar helper

Reuse first.

Create only if necessary.

---

# Hardcoded Values Policy

Avoid ALL hardcoded values whenever possible.

Move reusable values into Core.

Examples:

Colors

Sizes

Padding

Margin

Radius

Durations

Strings

Assets

Storage Keys

Animation values

Icons sizes

---

# Final Rule

Whenever I ask for a new Feature:

1. Inspect an existing feature.
2. Copy its architecture.
3. Follow the exact folder structure.
4. Follow the exact naming convention.
5. Follow the exact coding style.
6. Reuse Core Layer.
7. Never hardcode reusable values.
8. Never introduce a new architecture.
9. Keep the project consistent with the existing codebase.

Project consistency is always more important than generating new code quickly.