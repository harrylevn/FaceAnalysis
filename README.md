# 🎯 Flutter Project Rules

> **EN:** A single, unified standard template for all Flutter apps and games — Clean Architecture + Bloc/Cubit + Git Hooks + Strict Lint Rules.
>
> **VI:** Bộ tiêu chuẩn thống nhất duy nhất cho tất cả Flutter apps & games — Clean Architecture + Bloc/Cubit + Git Hooks + Lint Rules nghiêm ngặt.

[![Flutter](https://img.shields.io/badge/Flutter-3.x-blue?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.x-blue?logo=dart)](https://dart.dev)
[![License: MIT](https://img.shields.io/badge/License-MIT-green)](LICENSE)

---

## ⚡ Quick Start

```bash
# 1️⃣ Use this template on GitHub
#    Click "Use this template" → "Create a new repository"

# 2️⃣ Clone your new repo and run setup
git clone https://github.com/your-org/your-flutter-app
cd your-flutter-app
bash setup.sh

# 3️⃣ Start coding with confidence 🚀
flutter create .
```

---

## 📦 What's Included

| File | Purpose |
|---|---|
| `analysis_options.yaml` | 🔍 Strict Flutter/Dart lint rules |
| `.githooks/pre-commit` | 🎨 Format, analyze & security checks before each commit |
| `.githooks/commit-msg` | 📝 Conventional Commits message validation |
| `CODING_RULES.md` | 📐 Full coding standards & architecture guide |
| `.gitignore` | 🚫 Flutter-specific ignore rules (secrets, generated files, build artifacts) |
| `setup.sh` | 🛠️ One-command setup for all hooks and tools |
| `README.md` | 📖 This file |

---

## 🏛️ Project Structure — Clean Architecture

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

## 🌿 Git Workflow

### Branch naming

| Pattern | Use |
|---|---|
| `feat/short-description` | New feature |
| `fix/short-description` | Bug fix |
| `refactor/short-description` | Code refactoring |
| `chore/short-description` | Maintenance tasks |

### Commit message examples

```bash
feat(auth): add login with Google
fix(cart): correct total price when discount applied
docs: update README with setup instructions
refactor(home): extract product card to widget
chore: upgrade flutter_bloc to 8.1.6
test(auth): add unit tests for LoginCubit
```

---

## 🔍 Analysis Rules Overview

The `analysis_options.yaml` enforces:

- **Strict types** — `strict-casts`, `strict-inference`, `strict-raw-types`
- **Error-level** — `missing_return`, `missing_required_param`, `must_be_immutable`, `avoid_relative_lib_imports`
- **60+ linter rules** covering style, safety, readability, Flutter-specific and architecture patterns
- **Bloc lint rules** — `avoid_flutter_imports`, `avoid_public_bloc_methods`, etc.
- **Excluded** — generated files (`*.g.dart`, `*.freezed.dart`, `*.mocks.dart`, `*.config.dart`)

---

## ✏️ Customization

| Need | How |
|---|---|
| Change page width | Edit `formatter: page_width:` in `analysis_options.yaml` |
| Disable a lint rule | Set the rule to `false` in `linter: rules:` |
| Add more secret patterns | Add patterns to the `PATTERNS` array in `.githooks/pre-commit` |
| Change max file length | Edit the `300` threshold in `.githooks/pre-commit` |
| Skip hooks once | `git commit --no-verify` (not recommended) |

---

## 🧩 Recommended VS Code Extensions

| Extension | Purpose |
|---|---|
| [Dart](https://marketplace.visualstudio.com/items?itemName=Dart-Code.dart-code) | Dart language support |
| [Flutter](https://marketplace.visualstudio.com/items?itemName=Dart-Code.flutter) | Flutter toolkit integration |
| [Bloc](https://marketplace.visualstudio.com/items?itemName=FelixAngelov.bloc) | Bloc/Cubit snippets |
| [Error Lens](https://marketplace.visualstudio.com/items?itemName=usernamehw.errorlens) | Inline error highlighting |
| [Better Comments](https://marketplace.visualstudio.com/items?itemName=aaron-bond.better-comments) | Color-coded comments |
| [GitLens](https://marketplace.visualstudio.com/items?itemName=eamodio.gitlens) | Enhanced Git history |

---

## 🚀 Template Usage

### Mark as a GitHub Template

1. Go to your repository **Settings**
2. Check **"Template repository"** under the General section
3. Your team can now click **"Use this template"** on the GitHub UI

### Use the Template

1. Click **"Use this template"** → **"Create a new repository"**
2. Clone the repo: `git clone https://github.com/your-org/your-new-app`
3. Run `bash setup.sh` — done! ✅

---

## 📄 License

MIT — free to use, modify and distribute.

---

*Built with ❤️ for the Flutter community — contributions welcome!*
