# Contributing

## Contributing to Tallee

Thank you for your interest in contributing! Because this project is licensed under a restrictive source-available
license, all contributions (including pull requests, issues, and code snippets) are subject to the following legal
terms:

### 1. Permission for Forks & Pull Requests

Notwithstanding the terms of the `LICENSE` file, you are expressly permitted to publicly fork and modify this repository
on GitHub **solely for the purpose of submitting a Pull Request (Contribution) to this official repository**. Any other
distribution, publication, or public hosting of your fork remains strictly prohibited.

### 2. Contributor License Agreement (Grant of Rights)

By submitting a Contribution to this repository, you agree to the following terms:

1. **Original Authorship:** You represent that you are legally entitled to grant the rights below and that your
   Contribution is your original work (or that you have the necessary permissions to submit it without infringing
   third-party rights).
2. **Grant of Rights to Project Maintainers:** You grant the repository owners (LIQUID
   Development [Felix Kirchner, Mathis Kirchner, Yannick Weigert]) a perpetual, worldwide, non-exclusive, no-charge,
   royalty-free, irrevocable, and sublicensable license to use, reproduce, modify, prepare derivative works of, publicly
   display, distribute (including via the Google Play Store and Apple App Store), and commercially exploit your
   Contribution.
3. **Retention of Ownership:** Except for the license granted herein, you reserve all right, title, and interest in and
   to your Contribution. Your Contribution, once merged, will be distributed under the terms of this project's
   `LICENSE`.

## Code of Conduct

Everyone taking part in this project is expected to follow our [Code of Conduct](CODE_OF_CONDUCT.md).

## Code Style

We follow [Effective Dart](https://dart.dev/effective-dart) and the
[Flutter style guide](https://github.com/flutter/flutter/blob/main/docs/contributing/Style-guide-for-Flutter-repo.md).

Lint rules are defined in `analysis_options.yaml`. Format code with `dart format`
and make sure `flutter analyze` reports no issues.

### Project-specific rules

- Use package imports (`package:tallee/...`) instead of relative imports.
- Group constants in a class by topic, e.g. `AppIcons.group` or `InputLimits.playerName`.
- Access the database only through DAOs.
- Use the project's extensions, (lib/core/extensions)
- Report unexpected errors to Sentry with `Sentry.captureException`.

## Branch Guidelines

Branch names follow the pattern `<type>/<issue>-<short-description>`:

```
feature/123-new-ruleset
```

- **type**: matches the issue's `Type/…` label:
  - `bug`: defects in existing functionality
  - `dependencies`: dependency updates
  - `documentation`: READMEs, code comments, guides
  - `enhancement`: improvements to existing features
  - `feature`: new functionality
  - `hotfix`: urgent fixes for production
  - `refactoring`: refactoring without new functionality
  - `setup`: project configuration, tooling, infrastructure
  - `testing`: tests
- **issue** (optional): the issue number; the branch is then linked to the issue automatically
- **short-description**: lowercase ASCII letters (a-z), digits and hyphens

## Commit Guidelines

We follow [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/):

```
<type>[optional scope][!]: <description>

[optional body]

[optional footer(s)]
```

- **type** (required):
  - `feat`: new feature
  - `fix`: bug fix
  - `docs`: documentation only
  - `style`: formatting, no code change
  - `refactor`: code change that neither fixes a bug nor adds a feature
  - `perf`: performance improvement
  - `test`: adding or updating tests
  - `build`: build system or dependencies
  - `ci`: CI configuration
  - `chore`: other maintenance
  - `revert`: reverts a previous commit
- **scope** (optional): the affected area in parentheses, e.g. `feat(match result): …`
- **`!`** (optional): marks a breaking change, e.g. `feat(api)!: …`
- **description**: short summary in the imperative mood, no period at the end
- **body** (optional): more context, separated by a blank line
- **footer** (optional): `token: value` lines, e.g. `Refs: #693`, or `BREAKING CHANGE: <description>`

Examples:

- `feat(match result): add option to edit a saved result`
- `fix(statistics): correct win rate calculation for teams`
- `refactor(statistics)!: change structure of player stats`

## Git hooks

The `.githooks` directory contains hooks that check and apply these guidelines locally:

- `commit-msg`: checks the commit message format
- `prepare-commit-msg`: adds `Refs: #<issue>` to the commit footer, based on the branch name
- `pre-push`: checks the branch name when pushing a new branch

To enable the hooks, point git to this directory once per clone:

```
git config core.hooksPath .githooks
```

## Repository structure

```
lib/
├── core/            # App-wide basics: constants, enums, extensions, theme
├── data/
│   ├── db/          # Drift database and table definitions
│   ├── dao/         # Database access (queries per entity)
│   ├── models/      # Domain models
│   ├── dto/         # Data transfer objects
│   └── statistics/  # Statistic calculations
├── l10n/            # Translations (.arb files) and generated localizations
├── presentation/
│   ├── views/       # Screens, grouped by feature & navigation flow
│   ├── widgets/     # Reusable UI components
│   └── utils/       # UI helpers
├── services/        # Encapsulated logic for specific tasks (e.g. sharing, local preferences) 
├── state/           # State Management
└── main.dart
test/                # Tests, mirroring the lib/ structure
drift_schemas/       # Exported database schema versions for migrations
artefacts/           # Images / texts used in READMEs oder documentation
```

Generated code (e.g. `*.g.dart`, `lib/l10n/generated/`) is created with `build_runner`/`flutter gen-l10n` and must not
be edited by hand.
