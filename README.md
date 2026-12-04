# FeelTok

> **Feel the need. Knead the feel.**

FeelTok is an invite-only mobile and web app that helps people reconnect and strengthen their relationships by expressing six emotions. It is built for SWE6301 Agile Programming (Assignment 2) as a group project by three students.

- **Status:** Draft 1, Sprint 2 (30 Nov to 8 Dec 2026). Submission 10 Dec. Demo and viva 19 Dec.
- **Full requirements:** [FeelTok – Product Requirements Document (PRD).md](<FeelTok – Product Requirements Document (PRD).md>)

## Project vision

Chasing success and money weakens relationships, and many people feel disconnected from the people around them. FeelTok aims to replace negativity, doubt, fear and ego with positivity, appreciation and mindfulness. The customer's brief calls it an "ode to humanity".

A person is invited, joins by writing a short story about themselves, and then can:

- share short posts under one of the six **Hi Six** themes,
- log how they feel and look back on happy days in a calendar,
- see patterns in their emotions on an Emotions Index,
- read a curated feed of stories that match the Hi Six principles,
- chat in groups with the people they care about.

A Super Admin monitors users and their activity.

**The six Hi Six themes:** Love, Gratitude, Apology, Appreciation, Mindfulness, Thank you.

**Target users:** anyone who wants better personal and professional relationships, such as family, friends, colleagues, classmates and teachers.

## Feature status

No story is complete yet. All the screens are built and run on sample data while `DevFlags.mockBackend` is on (see below): onboarding, invite code, auth, feed, create post, notifications, calendar, Emotions Index, groups and chat, and settings. Nothing is saved to Supabase yet. The Supabase side (`verify_invite_code`, the `register` and `delete-account` Edge Functions, the tables and Row Level Security) is still to be built before any story can be tested end to end. A story is only marked Done when it meets the Definition of Done in the PRD (section 14).

| Key   | Story                                 | Priority | Status      |
| ----- | ------------------------------------- | -------- | ----------- |
| FA-1  | Invite-only code verification         | Must     | In progress (screens built, server function pending) |
| FA-3  | Story-based registration and login    | Must     | In progress (screens built, Edge Function pending) |
| FA-4  | Create Hi Six post                    | Must     | In progress (screens built with sample data) |
| FA-5  | Feed and emotion filters              | Must     | In progress (screens built with sample data) |
| FA-11 | Super Admin panel                     | Must     | Not started |
| FA-6  | Happiness Calendar and Emotions Block | Should   | In progress (screens built with sample data) |
| FA-9  | Emotions Index Dashboard              | Should   | In progress (screens built with sample data) |
| FA-10 | Groups and real-time chat             | Should   | In progress (screens built with sample data, no real-time yet) |

**Out of scope for this release:** push notifications (FA-12), invite-a-friend (FA-13), crowdfunding integration (FA-14), platforms to spread smiles (FA-15), direct one-to-one messages, social login and in-app payments.

## Planned tech stack

| Concern            | Choice                                                                              |
| ------------------ | ----------------------------------------------------------------------------------- |
| App                | Flutter (Dart) with Cupertino widgets (Apple design guidelines), one codebase for Android and web |
| Backend            | Supabase: Auth, Postgres with Row Level Security, Realtime, Storage, Edge Functions |
| State management   | None yet, plain `ChangeNotifier` for auth state (Riverpod to be confirmed)          |
| Navigation         | `go_router`                                                                         |
| Admin panel        | Flutter Web, second entry point `lib/main_admin.dart`                               |
| Hosting            | Netlify for web builds, APK attached to a GitHub Release                            |
| Testing            | `flutter_test`, widget tests, `integration_test`, Zephyr for acceptance tests       |
| Project management | Jira (Scrum), Zephyr, Reetro, Figma                                                 |

`supabase_flutter` and `go_router` are in place. Other packages are added as each story needs them.

## Getting started

### Prerequisites

- [Flutter](https://docs.flutter.dev/get-started/install) (stable channel), Dart SDK `^3.10.4`
- Chrome for the web build, and an Android emulator or device for mobile
- Run `flutter doctor` and fix anything it reports

### Install dependencies

```bash
git clone <repo-url>
cd feeltok
flutter pub get
```

### Configure Supabase and run

Keys are passed at build time and never committed.

1. Copy the example file and fill in your own Supabase project values:

   ```bash
   cp .env.example .env
   ```

   ```text
   SUPABASE_URL=https://<your-project>.supabase.co
   SUPABASE_ANON_KEY=<your-anon-key>
   ```

2. Run with the file:

   ```bash
   flutter run -d chrome --dart-define-from-file=.env
   ```

   For an Android emulator or device, replace `-d chrome` with the device id from `flutter devices`.

- Use only the **anon** key in the app. The `service_role` key must never appear in Flutter code or in GitHub.
- `.env` is git-ignored. If the keys are missing, the app shows a setup message instead of crashing.
- Database changes will live in `supabase/migrations/` so any teammate can rebuild the database and load the demo data.

### Mock backend (temporary)

While the screens are being built, `DevFlags.mockBackend` in `lib/core/config/dev_flags.dart` is `true`. Any six-character invite code is accepted, and sign-up, sign-in, forgot password and reset password succeed without Supabase. Set it to `false` once the Supabase functions and tables exist.

### Light and dark theme

The app follows the phone's appearance by default. Settings > Themes lets you choose System, Light or Dark. The choice is not remembered after the app closes.

### Onboarding photos

The three onboarding photos are in `assets/images/` as `onboarding-image1.jpg`, `onboarding-image2.jpg` and `onboarding-image3.jpg`, sized for phone screens (about 2532 pixels tall). If you replace them, resize large originals first so the app stays small.

### Checks before every commit

```bash
flutter analyze
flutter test
```

## Project structure

```text
feeltok/
  assets/                fonts (Geist, Dancing Script) and images
  lib/
    main.dart            mobile and web user app
    app.dart             root widget: theme and router
    core/
      config/            build-time environment values
      error/             plain-language error messages
      network/           Supabase client
      routes/            route paths, guards, home shell with the tab bar
      styles/            colours, text styles, spacing, ThemeData
    widgets/             shared widgets used by more than one feature
    features/            each feature has data/, domain/, screens/, widget/
                         onboarding, invite, auth, profile, feed,
                         calendar, insights, groups
  test/                  unit and widget tests, mirrors lib/
  integration_test/
  supabase/              (planned) migrations, seed.sql, functions
  docs/                  (planned) design, evidence per sprint
```

A widget used by one feature lives in that feature's `widget/` folder, for example `features/auth/widget/`. A widget used by more than one feature lives in `lib/widgets/`. `main_admin.dart` (the Super Admin entry point) will be added with FA-11.

## Design

Designs are in Figma. The app follows Apple's Human Interface Guidelines and uses Cupertino widgets. Where Figma and the guidelines disagree, the guidelines win (iOS type scale, 44-point touch targets). Design tokens (green `#A2FD7B`, yellow `#FFD000`, grey `#F0F0F0`, red `#FB1717`, Geist font) are kept in `lib/core/styles/` so all three developers produce the same look. See PRD section 10 for the full list.

## Team workflow

- `main` is protected. Changes arrive through a pull request with at least one review.
- One branch per story, for example `feature/FA-6-calendar`.
- Every commit message starts with the Jira key, for example `FA-6: add month grid for calendar`.
- Never commit keys or `.env` files.

## Testing

Every story is tested by manual acceptance tests in Zephyr (Given, When, Then scenarios) and by automated Flutter tests for the main logic. Results are exported to `docs/evidence/`.

## Data and privacy

FeelTok handles user data: names, emails, personal stories, posts, emotion logs and group messages. Access is enforced in the database with Row Level Security, so users only see what they are allowed to see, and passwords are handled only by Supabase Auth.

The lecturer and supervisor can test the app to check that it works. Access is by invite code, and the team will provide codes and demo accounts for this purpose.

## Team

| Person | Name                 | Stories                               |
| ------ | -------------------- | ------------------------------------- |
| A      | Mohammad Abdullah    | FA-1, FA-3, FA-11                     |
| B      | Mariama Diarrassouba | FA-4, FA-5, FA-10                     |
| C      | Martha Agu           | FA-6, FA-9, foundation and repository |
