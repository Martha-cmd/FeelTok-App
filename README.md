# FeelTok

> **Feel the need. Knead the feel.**

FeelTok is an invite-only mobile and web app that helps people reconnect and strengthen their relationships by expressing six emotions. It is built for SWE6301 Agile Programming (Assignment 2) as a group project by three students.

- **Status:** Draft 1, Sprint 2 (30 Nov to 8 Dec 2026). Submission 15 Dec. Demo and viva 19 Dec.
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

No story is marked Done yet. The screens are connected to Supabase in code (database, access rules and server functions are in `supabase/`), and are deployed to the shared project, but still need to be tested end to end. A story is only marked Done when it meets the Definition of Done in the PRD (section 14).

| Key   | Story                                 | Priority | Status      |
| ----- | ------------------------------------- | -------- | ----------- |
| FA-1  | Invite-only code verification         | Must     | In progress (connected to the live project, being tested) |
| FA-3  | Story-based registration and login    | Must     | In progress (connected to the live project, being tested) |
| FA-4  | Create Hi Six post                    | Must     | In progress (connected to the live project, being tested) |
| FA-5  | Feed and emotion filters              | Must     | In progress (connected to the live project, being tested) |
| FA-13 | Invite-a-friend (one single-use code per member) | Could | In progress (connected to the live project, being tested) |
| FA-11 | Super Admin panel                     | Must     | Admin login, registered users and user activity screens implemented; separate admin-site deployment and live role verification pending |
| FA-6  | Happiness Calendar and Emotions Block | Should   | In progress (connected to the live project, being tested) |
| FA-9  | Emotions Index Dashboard              | Should   | In progress (connected to the live project, being tested) |
| FA-10 | Groups and real-time chat             | Should   | In progress (connected with real-time chat, being tested with two accounts) |

**Out of scope for this release:** push notifications (FA-12), crowdfunding integration (FA-14), platforms to spread smiles (FA-15), direct one-to-one messages, social login and in-app payments.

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

### Configure and run

Keys are passed at build time and never committed.

1. Copy the example file and fill in the Supabase project values:

   ```bash
   cp .env.example .env
   ```

   ```text
   SUPABASE_URL=https://<your-project>.supabase.co
   SUPABASE_ANON_KEY=<your-anon-or-publishable-key>
   MOCK_BACKEND=false
   ```

2. Run with the file:

   ```bash
   flutter run -d chrome --dart-define-from-file=.env
   ```

   For a phone or emulator, replace `-d chrome` with the device id from `flutter devices`.

- `MOCK_BACKEND=true`, or leaving it out, runs the app on made-up data in memory with no Supabase project. Any six-character invite code is accepted and nothing is saved.
- The onboarding screens show once per device. After that, and after logging out or deleting an account, the app opens on the sign-in screen, which has an "Enter invite code" link. To see onboarding again, clear the app's data or reinstall it.
- The Notifications screen shows three fixed FeelTok tips and nothing else (push notifications, FA-12, are out of scope). The feed shows members' posts and FeelTok's curated stories.
- Use only the **anon** (publishable) key in the app. The `service_role` key must never appear in Flutter code or in GitHub.
- `.env` is git-ignored. With `MOCK_BACKEND=false` and no keys, the app shows a setup message.

### Run it in a GitHub Codespace

A Codespace needs no installs on your own computer. The `.devcontainer` folder installs Flutter (the version in `.flutter-version`) when the Codespace is created.

1. Once, in the GitHub repo: **Settings > Secrets and variables > Codespaces**, add `SUPABASE_URL`, `SUPABASE_ANON_KEY` and `MOCK_BACKEND` (`false`). Use the anon key only.
2. Open the repo, then **Code > Codespaces > Create codespace on main**.
3. In the Codespace terminal run `bash scripts/run_web.sh`. The app opens on forwarded port 8080. Press `r` to hot reload after a change.

### Run the Super Admin panel (FA-11)

The panel is a second entry point in the same project. It only shows data to a Super Admin; the database refuses everyone else.

```bash
flutter run -d chrome -t lib/main_admin.dart --dart-define-from-file=.env
```

In a Codespace, run `FLUTTER_TARGET=lib/main_admin.dart bash scripts/run_web.sh`. A Super Admin is made by setting `role` to `super_admin` on that person's row in the `profiles` table (Table Editor or SQL Editor); the app cannot do this.

### Host the web app (Netlify)

Netlify can build and publish the app on every push to GitHub. `netlify.toml` and `scripts/netlify_build.sh` do the work, including installing Flutter.

1. In Netlify: **Add new site > Import an existing project**, pick the GitHub repo and the `main` branch. The build settings come from `netlify.toml`.
2. In **Site configuration > Environment variables**, add `SUPABASE_URL`, `SUPABASE_ANON_KEY` and `MOCK_BACKEND` (`false`).
3. Deploy. The first build takes a few minutes.
4. Add the site's address to Supabase under **Authentication > URL Configuration** (Site URL and Redirect URLs).

Everyone who opens the site shares the one real database, so use made-up content.

The Super Admin panel is a separate web app, so it does not appear as a tab in the regular mobile app. To publish it, create a second Netlify site from the same repo and `main` branch. Set its Netlify configuration file to `netlify.admin.toml`; this builds `lib/main_admin.dart` instead of the regular app. Add `SUPABASE_URL`, `SUPABASE_ANON_KEY` and `MOCK_BACKEND=false` to that site's environment variables, deploy it, then add its address to Supabase under **Authentication > URL Configuration > Redirect URLs**. Share the resulting admin-site address only with the project team. Never add a Supabase service-role key to Netlify's client-side build variables.

When the app runs on made-up data (`MOCK_BACKEND` true or missing), a red "DEMO DATA" ribbon shows in the corner of every screen.

### Set up the Supabase project (once)

You need the [Supabase CLI](https://supabase.com/docs/guides/cli) and access to the project. The project reference is the first part of `SUPABASE_URL`.

```bash
supabase login
supabase link --project-ref <project-ref>
supabase db push --remote --include-seed
supabase functions deploy register --no-verify-jwt --use-api
supabase functions deploy delete-account --no-verify-jwt --use-api
```

Then in the Supabase dashboard:

1. **Authentication > Sign In / Providers:** turn off "Allow new users to sign up". Accounts are created only by the `register` function.
2. **Authentication > URL Configuration:** set the Site URL to the web app's address, and add that address, `http://localhost:*` and `feeltok://reset-password` to the Redirect URLs.
3. **Table Editor > invite_codes:** copy a code to register with. `seed.sql` creates five random ones that last 30 days.
4. Optional demo data: create `amara@example.com`, `okafor@example.com` and `tunde@example.com` under **Authentication > Users** (with Auto Confirm), then run `supabase/seed_demo.sql` in the SQL Editor. Tunde is the Super Admin.

Password reset emails use Supabase's built-in mail service, which is rate limited and may only deliver to the project team's addresses. Add your own SMTP provider to send to anyone.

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
      network/           Supabase client and session data
      routes/            route paths, guards, home shell with the tab bar
      styles/            colours, text styles, spacing, ThemeData
    widgets/             shared widgets used by more than one feature
    features/            each feature has data/, domain/, screens/, widget/
                         onboarding, invite, auth, profile, feed,
                         calendar, insights, groups
  test/                  unit and widget tests, mirrors lib/
  integration_test/
  supabase/              migrations, seed data and Edge Functions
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
