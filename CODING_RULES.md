# 📐 Flutter Coding Rules

> Bộ tiêu chuẩn thống nhất cho Flutter apps & games — Clean Architecture + Bloc/Cubit
>
> Unified coding standards for Flutter apps & games — Clean Architecture + Bloc/Cubit

---

## 📁 Project Structure — Clean Architecture

```
lib/
├── app/                        # App-level config (theme, routes, DI)
│   ├── app.dart
│   ├── routes.dart
│   └── di/
│       └── injection.dart
├── core/                       # Shared utilities / Tiện ích dùng chung
│   ├── error/
│   │   ├── failures.dart
│   │   └── exceptions.dart
│   ├── network/
│   │   └── api_client.dart
│   ├── utils/
│   │   ├── logger.dart
│   │   └── validators.dart
│   └── constants/
│       ├── app_colors.dart
│       ├── app_strings.dart
│       └── app_dimens.dart
├── features/
│   ├── auth/
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   ├── models/
│   │   │   └── repositories/
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   ├── repositories/
│   │   │   └── usecases/
│   │   └── presentation/
│   │       ├── bloc/
│   │       ├── pages/
│   │       └── widgets/
│   └── home/
│       ├── data/
│       ├── domain/
│       └── presentation/
└── main.dart
```

---

## 📏 Size Limits / Giới hạn kích thước

| Target | Limit | Level |
|---|---|---|
| File length | ≤ 300 lines | ⚠️ Warning |
| Function length | ≤ 50 lines | ⚠️ Warning |
| Function parameters | ≤ 5 | ⚠️ Warning |
| `build()` method | ≤ 80 lines | ⚠️ Warning |
| Nesting depth | ≤ 4 | ❌ Error |

---

## 🏷️ Naming Conventions / Quy tắc đặt tên

| Element | Convention | Example |
|---|---|---|
| File | `snake_case` | `user_profile_page.dart` |
| Class | `PascalCase` | `UserProfilePage` |
| Variable | `camelCase` | `userName` |
| Constant | `camelCase` | `defaultTimeout` |
| Private member | `_prefix` | `_controller` |
| Bloc Event | `PascalCase` | `LoginSubmitted` |
| Bloc State | `PascalCase` | `LoginSuccess` |
| Cubit | `*Cubit` | `AuthCubit` |
| Repository | `*Repository` | `UserRepository` |
| UseCase | `*UseCase` | `GetUserUseCase` |

---

## 🧩 Bloc/Cubit Rules / Quy tắc Bloc/Cubit

1. **No Flutter imports in Bloc/Cubit** — Business logic must not depend on Flutter UI packages. / Logic nghiệp vụ không được phụ thuộc vào UI Flutter.
2. **Bloc only receives events** — Never call Bloc methods directly from UI; always dispatch events. / Chỉ dispatch events từ UI, không gọi method trực tiếp.
3. **Cubit methods return `void`** — Cubit methods emit states internally; they must not return values. / Cubit methods emit state nội bộ, không return giá trị.
4. **1 Cubit = 1 feature** — Each feature has its own dedicated Cubit/Bloc. / Mỗi tính năng có Cubit/Bloc riêng.
5. **State must be immutable** — Use `const` constructors and `Equatable` for state classes. / State phải bất biến, dùng `Equatable`.
6. **No `BlocListener` inside `build()`** — Place `BlocListener` above the widget tree, not inside `build` methods. / Đặt `BlocListener` bên ngoài `build()`.

---

## 🏛️ Clean Architecture Rules / Quy tắc Clean Architecture

1. **Domain has no external dependencies** — Domain layer contains only pure Dart; no Flutter, no packages. / Domain layer chỉ dùng pure Dart.
2. **Data implements Domain interfaces** — Repository implementations in `data/` must implement contracts defined in `domain/`. / `data/` triển khai interface từ `domain/`.
3. **Presentation only knows Domain** — UI layer interacts with UseCases and Entities, never with data sources directly. / UI chỉ tương tác với UseCases/Entities.
4. **Use DI with get_it + injectable** — All dependencies injected via service locator; avoid `new` in business logic. / Dùng DI cho tất cả dependencies.
5. **Each UseCase does one thing** — A UseCase class has a single `call()` method performing exactly one business action. / Mỗi UseCase chỉ làm 1 việc.

---

## 🌿 Git Workflow / Quy trình Git

### Branch naming / Đặt tên branch

```
feat/short-description      # New feature / Tính năng mới
fix/short-description       # Bug fix / Sửa bug
refactor/short-description  # Refactoring
chore/short-description     # Maintenance tasks / Việc bảo trì
```

### Commit message format / Định dạng commit

```
type(scope)?: description (max 72 chars)
```

**Examples / Ví dụ:**
```
feat(auth): add biometric login
fix(cart): correct total when discount applied
docs: update README setup steps
refactor(home): extract product card widget
chore: upgrade flutter_bloc to 8.1
```

### PR checklist / Danh sách kiểm tra PR

- [ ] Code follows naming conventions
- [ ] `flutter analyze` passes with no errors
- [ ] No hardcoded secrets or API keys
- [ ] Files under 300 lines
- [ ] Unit tests added for new logic
- [ ] `build()` under 80 lines

---

## 📦 Recommended Dependencies / Thư viện khuyến nghị

### Runtime

```yaml
dependencies:
  flutter_bloc: ^8.1.6   # State management
  bloc: ^8.1.4           # Core Bloc library
  equatable: ^2.0.5      # Value equality for states/entities
  get_it: ^7.7.0         # Service locator / Dependency injection
  injectable: ^2.4.4     # Code generation for get_it
  dartz: ^0.10.1         # Functional programming (Either, Option)
  dio: ^5.6.0            # HTTP client
```

### Development

```yaml
dev_dependencies:
  injectable_generator: ^2.6.2
  build_runner: ^2.4.13
  flutter_lints: ^4.0.0
  mocktail: ^1.0.4       # Mocking for tests
  bloc_test: ^9.1.7      # Testing Bloc/Cubit
  bloc_lint: ^0.1.0      # Required for bloc: rules in analysis_options.yaml
```

> ⚠️ **Note:** The `bloc:` rules section in `analysis_options.yaml` requires the `bloc_lint` package.
> Without it, bloc rules will be silently ignored.

---

## 🔐 Security Rules / Quy tắc bảo mật

- ❌ **Never** hardcode API keys, passwords, or tokens in source code.
- ✅ Use `.env` files (excluded from git) or platform-specific secret stores.
- ✅ Use `flutter_secure_storage` for sensitive runtime data.
- ✅ The pre-commit hook automatically scans for common secret patterns.

---

## 🛠️ Tools Setup / Cài đặt công cụ

Run the setup script to activate Git hooks:

```bash
bash setup.sh
```

This configures:
- `dart format` — auto-formatter on commit
- `flutter analyze` — static analysis on commit
- Security scan — detects hardcoded secrets
- Commit message validation — enforces Conventional Commits

---

*Last updated: 2025 — maintained by the Flutter team.*
