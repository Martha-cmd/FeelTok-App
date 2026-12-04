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

Nothing is complete yet. The repository currently holds the Flutter project scaffold and the PRD. This table is updated as stories are finished, and a story is only marked Done when it meets the Definition of Done in the PRD (section 14).

| Key   | Story                                 | Priority | Status      |
| ----- | ------------------------------------- | -------- | ----------- |
| FA-1  | Invite-only code verification         | Must     | Not started |
| FA-3  | Story-based registration and login    | Must     | Not started |
| FA-4  | Create Hi Six post                    | Must     | Not started |
| FA-5  | Feed and emotion filters              | Must     | Not started |
| FA-11 | Super Admin panel                     | Must     | Not started |
| FA-6  | Happiness Calendar and Emotions Block | Should   | Not started |
| FA-9  | Emotions Index Dashboard              | Should   | Not started |
| FA-10 | Groups and real-time chat             | Should   | Not started |

**Out of scope for this release:** push notifications (FA-12), invite-a-friend (FA-13), crowdfunding integration (FA-14), platforms to spread smiles (FA-15), direct one-to-one messages, social login and in-app payments.

## Planned tech stack

| Concern            | Choice                                                                              |
| ------------------ | ----------------------------------------------------------------------------------- |
| App                | Flutter (Dart), one codebase for Android and web                                    |
| Backend            | Supabase: Auth, Postgres with Row Level Security, Realtime, Storage, Edge Functions |
| State management   | Riverpod (to be confirmed by the team)                                              |
| Navigation         | `go_router`                                                                         |
| Admin panel        | Flutter Web, second entry point `lib/main_admin.dart`                               |
| Hosting            | Netlify for web builds, APK attached to a GitHub Release                            |
| Testing            | `flutter_test`, widget tests, `integration_test`, Zephyr for acceptance tests       |
| Project management | Jira (Scrum), Zephyr, Reetro, Figma                                                 |

Only the Flutter scaffold is in place today. The other packages and the Supabase project are added as each story needs them.

## Getting started

### Prerequisites

- [Flutter](https://docs.flutter.dev/get-started/install) (stable channel), Dart SDK `^3.10.4`
- Chrome for the web build, and an Android emulator or device for mobile
- Run `flutter doctor` and fix anything it reports

### Run the app

```bash
git clone <repo-url>
cd feeltok
flutter pub get
flutter run -d chrome
```

### Supabase configuration (planned)

Once the Supabase client is added, keys are passed at build time and never committed:

```bash
flutter run -d chrome \
  --dart-define=SUPABASE_URL=<your-project-url> \
  --dart-define=SUPABASE_ANON_KEY=<your-anon-key>
```

- Use only the **anon** key in the app. The `service_role` key must never appear in Flutter code or in GitHub.
- A `.env.example` with empty values will be provided.
- Database changes will live in `supabase/migrations/` so any teammate can rebuild the database and load the demo data.

### Checks before every commit

```bash
flutter analyze
flutter test
```

## Planned project structure

```text
feeltok/
  lib/
    main.dart            mobile and web user app
    main_admin.dart      Super Admin web entry point
    theme/               colours, text styles, spacing, ThemeData
    core/                Supabase client, router, error handling
    widgets/             shared buttons, inputs, cards, bottom bar
    features/            onboarding, invite, auth, profile, feed, posts,
                         calendar, insights, groups, admin
  test/                  unit and widget tests, mirrors lib/
  integration_test/
  supabase/              migrations, seed.sql, functions
  docs/                  design, evidence per sprint
```

## Design

Designs are in Figma. Design tokens (green `#A2FD7B`, yellow `#FFD000`, grey `#F0F0F0`, red `#FB1717`, Geist font) are kept in one `theme/` folder so all three developers produce the same look. See PRD section 10 for the full list.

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
