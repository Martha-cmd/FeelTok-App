# FeelTok – Product Requirements Document (PRD)

As of Dec 4, 2026 · SWE6301 Agile Programming · Group project (Assignment 2)

## 1. How to use this PRD with Claude Code

This PRD defines what to build for FeelTok: a Flutter and Supabase mobile app plus a Super Admin panel, delivered for SWE6301 Assignment 2. Read it together with `CLAUDE.md` before writing any code, and build one user story at a time.

- **Status:** Draft 1, 4 Dec 2026. Sprint 2 runs 30 Nov to 8 Dec. Submission is 15 Dec (confirmed 9 Dec; it was 10 Dec). Demo and viva are on 19 Dec.
- **Who builds:** a group of three students (Person A, Person B, Person C). Every story has one owner (section 7). Work only on the story you are asked to build.
- **Source of truth:** story wording and acceptance criteria in section 7 match Jira (FA-1 to FA-11). If Jira, a teammate or the lecturer disagrees with this PRD, the newer decision wins. Flag the conflict in the pull request.
- **People must understand the code.** Each student is examined in a viva on their own contribution, and Generative AI use is allowed only when it is fact-checked and acknowledged. Explain what you generate, keep changes small, and prefer simple code over clever code.
- **Where to look:** vision and scope (sections 2 and 3), course rules (4), requirements (5 to 8), design (10), architecture and data (11 and 12), workflow and testing (13 and 14), plan and risks (15 and 16), build order and rules for Claude Code (17).

## 2. Product overview and vision

FeelTok is an invite-only app that helps people reconnect and strengthen their relationships by expressing six emotions: love, gratitude, apology, appreciation, mindfulness and saying thank you. The customer's brief calls it an "ode to humanity". The tagline is "Feel the need. Knead the feel."

**The problem.** Chasing success and money weakens relationships, and many people feel disconnected from the people around them. FeelTok aims to replace negativity, doubt, fear and ego with positivity, appreciation and mindfulness.

**The idea.** A person is invited, joins by writing a short story about themselves, and then:

- shares short posts under one of the six "Hi Six" themes,
- logs how they feel and looks back on happy days in a calendar,
- sees patterns in their emotions on an Emotions Index,
- reads a curated feed of stories that match the Hi Six principles,
- chats in groups with the people they care about.

A Super Admin monitors users and their activity.

**The six Hi Six themes** (fixed list used everywhere in the app): Love, Gratitude, Apology, Appreciation, Mindfulness, Thank you.

**Target users.** Anyone who wants better personal and professional relationships: parents and grandparents, siblings, cousins and friends, spouses and in-laws, teachers and classmates, colleagues and bosses, and domestic helpers.

**Customer.** The module lecturer plays the customer. The group must hand in a coded application, not only a design, and demonstrate it at the end of each sprint and at the end of the project.

## 3. Goals, non-goals and success criteria

The goal is a working, demonstrable FeelTok release by the end of Sprint 2 (8 Dec), with every Must Have story finished and tested, and the Should Have stories finished in priority order as time allows.

**Product goals**

1. Only invited people can join the app (FA-1).
2. A new user can register with a short story and sign in (FA-3).
3. A user can post under a Hi Six theme and read a filterable feed (FA-4, FA-5).
4. A user can look back on logged emotions in a calendar and see counts per emotion (FA-6, FA-9).
5. Users can create groups and chat in real time (FA-10).
6. A Super Admin can see all users and their activity (FA-11).

**Success criteria** (targets for the demo; the team measures them in Zephyr and Jira)

| Measure | Target |
| --- | --- |
| Must Have stories (34 points) done and demonstrated | 5 of 5 by 8 Dec |
| Acceptance scenarios passing in the final Zephyr cycle | At least 90% of all written scenarios, with every Must Have scenario passing |
| Access rules (invite code, group membership, admin role) | 100% of the security test cases pass |
| Feed, calendar and index screens load on a normal mobile connection | Within 3 seconds |
| A new teammate can run the app from the README | Under 30 minutes |
| App reachable by the lecturer without installing tools | A web link, plus an Android APK as backup |

**Non-goals for this release**

- Push notifications, crowdfunding and "platforms to spread smiles" (section 8). Invite-a-friend moved into scope on 9 Dec (D19).
- Direct one-to-one messages. The brief only asks for group chat, and a group of two people covers the same need. Confirm with the lecturer (section 16).
- Publishing to the App Store or Google Play.
- Payments, ads, analytics dashboards and machine-learning features.
- Real user data. All demo data is made up.

## 4. Course and assessment constraints

The work is marked as part of SWE6301 Agile Programming, so the build must produce evidence as well as code. The group project is 50% of the portfolio, the individual report is 30% and the demo and viva are 20%.

**What the group project is marked on (50 marks)**

| Item | Marks | What the build and repo must show |
| --- | --- | --- |
| Project vision | 4 | Section 2 of this PRD, in the README |
| Hardware and software requirements | 4 | Sections 9 and 11 |
| Product backlog | 6 | Jira backlog, MoSCoW labels, story points |
| Sprint backlog | 6 | Sprint 1 and 2 with goals, sub-tasks and a burndown chart |
| Risk analysis | 6 | Risk log (section 16 feeds it) |
| Testing strategy and implementation | 6 | Zephyr test cases linked to stories, one cycle per sprint, Flutter tests |
| Sprint review meeting | 3 | Demo notes and updated backlog |
| Sprint retrospective meeting | 3 | Reetro board and actions turned into Jira tasks |
| Project management app (Jira) | 6 | Up-to-date board, epics, stories, sub-tasks |
| Daily stand-up evidence | 6 | Dated recordings or notes |

**Rules that shape the build**

- The lecturer requires a coded application and an Admin panel, and plays the customer.
- Demos happen at the end of each sprint and at the end of the project, so every sprint must end with something that runs.
- The viva asks each student about Agile, risk, testing and their own contribution and role. Commits and pull requests must show who built what, with Jira keys in the messages.
- Generative AI is allowed (Category B) if it is fact-checked, rewritten where it is text, and acknowledged. The README must carry an AI statement saying what was generated and how it was checked.
- The submission zip is named `SWE6301_A2_IDnumber_Name` for the individual report. The group zip follows the folder plan: README, project (app, admin, Supabase migrations, build), risk log, backlog, sprint backlogs, user stories, testing, evidence, requirements and design.
- The README must declare which features are complete and which are not.
- Each student's 4,000-word report is a separate Word document and is not part of this repo.

**Key dates**

| Date | Event |
| --- | --- |
| 30 Nov to 8 Dec | Sprint 2 |
| 5 Dec | Tutorial feedback |
| 15 Dec | Submission (confirmed 9 Dec; the Module Guide said 10 Dec) |
| 19 Dec | Demo and viva |

## 5. Users, roles and permissions

There are three kinds of visitor. Access is enforced in the database with Row Level Security, not only in the app screens.

| Role | Who they are | What they can do |
| --- | --- | --- |
| Visitor (no code) | Someone who opens the app without an invite | See that FeelTok is invite-only. Cannot go further. |
| Invited visitor | Holds a valid, unused invite code | Verify the code, then register. |
| User | Registered person with role `user` | Everything in the permission table below for users. |
| Super Admin | Account with role `super_admin` | View all users and their activity in the admin panel. Cannot read private group messages unless the team decides otherwise. |

**Permission rules**

| Data | Who can read | Who can write |
| --- | --- | --- |
| Own profile | The owner; Super Admin | The owner |
| Other users' public profile (name, story) | Any signed-in user | No one |
| Posts | Any signed-in user | The author creates and deletes their own |
| Post likes | Any signed-in user (counts only in the app) | Each person adds and removes their own like (D23) |
| Curated stories | Any signed-in user | Super Admin only |
| Emotion logs (calendar and index data) | The owner; Super Admin (counts and recent activity) | The owner adds them and may delete one for 5 hours after logging it (D25); no edits |
| Invite codes | Server functions only | Server functions and the Super Admin; each member gets their own single-use code through a function (D19) |
| Groups and messages | Members of that group only | Members add messages; the creator manages the group |
| Admin views | Super Admin only | Super Admin only |

There is no public sign-up. Invite codes come from two places: the Super Admin or the database seed, and members themselves (D19, FA-13). A member holds one code at a time and it works once.

**Example personas for demo data (made up)**

- Amara, 29, a teacher who wants to say thank you to her mentor.
- Tunde, 34, a manager who logs gratitude daily and looks at his Emotions Index.
- Mrs Okafor, 61, a grandmother who joins a family group to chat.

## 6. Core concepts and user journeys

Five terms appear everywhere in the product. Use them exactly in code, screens and tests.

| Term | Meaning |
| --- | --- |
| Hi Six theme | One of six fixed themes: Love, Gratitude, Apology, Appreciation, Mindfulness, Thank you |
| Hi Six post | A short public message a user posts under exactly one theme. A user posts one at a time; there is no need to post all six |
| Emotion log | A private entry for a date: a theme and an optional note. It feeds the Happiness Calendar and the Emotions Index |
| Emotions Block | The card under the calendar that lists the emotions logged on the selected day |
| Curated story | An article added by the Super Admin and shown in the feed, matched to a Hi Six theme |

Decision D1 (section 16), settled 9 Dec: posting a Hi Six post also logs that emotion for the day, in one step. The Log emotion screen has a "Share to feed" switch (today only) that posts the note as well.

**Journey 1: first visit**

1. The app opens on the splash screen. A first-time visitor then sees three onboarding screens (D20). After that, a signed-out visitor opens on the sign-in screen.
2. The person enters an invite code. A valid, unused code opens registration. An invalid, expired or used code shows an error. No code means no access.
3. The person registers with name, email, password and a short story about themselves.
4. The person lands on the home feed.

**Journey 2: daily use**

1. From the home feed the person taps the green "+" button to post under a Hi Six theme or to log an emotion.
2. They scroll the feed of members' posts and FeelTok's curated stories, and filter it by emotion. The notifications screen keeps three fixed tips until push notifications exist (D22).
3. They open the Calendar to see logged days and tap a day to see its Emotions Block.
4. They open the Emotions Index to see counts per emotion, a streak and the chosen period (week or month).

**Journey 3: groups**

1. The person opens the Chat tab, creates a group, names it and adds members.
2. Members send and receive messages in real time. People outside the group cannot open it.
3. The group creator can edit or delete the group.

**Journey 4: Super Admin**

1. The admin signs in to the web panel. A normal user who tries is refused.
2. The admin sees all users with registration date and status, opens a user and sees recent activity.
3. The admin can add curated stories and create invite codes.

The home navigation has four tabs: Feed, Calendar, Groups and Settings (D15), with a floating bar and a green "+" button. The "+" button opens a sheet with "Post a Hi Six" and "Log an emotion". The Settings tab holds the profile card.

## 7. Functional requirements

Eight stories are in scope: five Must Have (34 points) and three Should Have (23 points), 57 points in total. Acceptance criteria are written as Given, When, Then and match Jira. Every screen needs a loading, empty and error state in addition to what is listed.

| Key | Story | Owner | Points | Priority | Epic | Sprint (plan) |
| --- | --- | --- | --- | --- | --- | --- |
| FA-1 | US1 Invite-only code verification | A | 5 | Must | Onboarding | 1 |
| FA-3 | US2 Story-based registration | A | 8 | Must | Onboarding | 1 |
| FA-4 | US3 Create Hi Six post | B | 5 | Must | Emotions and content | 1 |
| FA-5 | US4 Feed and emotion filters | B | 8 | Must | Emotions and content | 1 |
| FA-6 | US5 Happiness Calendar and Emotions Block | C | 5 | Should | Emotions and content | 1 |
| FA-9 | US6 Emotions Index Dashboard | C | 5 | Should | Emotions and content | 2 |
| FA-10 | US7 Groups and chat | B | 13 | Should | Community | 2 |
| FA-11 | US8 Super Admin panel | A | 8 | Must | Administration | 2 |

### FA-1 US1 Invite-only code verification

As an invited person, I want to enter my invite code so that I can prove I was invited and start registering.

- **Valid code:** Given I open the app for the first time, when I enter a valid unused code, then I reach the registration screen and the code is marked used.
- **Invalid, expired or used code:** Given I enter such a code, when I tap Verify, then I see an error and cannot register.
- **No code:** Given I have no code, when I open the app, then I see that FeelTok is invite-only and cannot bypass it.
- **Build notes:** verify on the server with a database function, never only in the app. A code is single use and has an expiry. Mark it used only when registration succeeds, so a failed registration does not burn the code.
- **Already have an account:** Given I am a returning user, when I tap "Already have an account? Log in" on the code screen, then I go to the sign-in screen and do not need a code.
- **Last onboarding page:** it has an "Enter invite code" button and, under it, "Already have an account? Log in", which goes to sign-in. There is no separate Log in button.
- **Sign-in screen:** under the Sign in button it has "Don't have an account? Enter invite code", for people who land there without an account (D20).
- **Code format:** six letters or digits, shown as `XXX-XXX` in six boxes. The app removes the dash and upper-cases the code before checking it.
- **Screens:** splash, three onboarding screens, enter invite code.

### FA-3 US2 Story-based registration

As a new user, I want to register by writing a short story about myself so that people I connect with know who I am.

- **Successful registration:** Given I have a verified code, when I submit a valid username, email, password, matching confirmation and story, then my account is created and I am signed in.
- **Invalid details:** Given I use an existing email or a weak password, when I submit, then I see a clear error and nothing is saved.
- **Login and logout:** Given I am registered, when I log out and log in again, then I return to my home screen. After logging out I land on the sign-in screen, not onboarding (D20).
- **Build notes:** Supabase Auth for email and password, and a `profiles` row holding the story. The username is saved as `profiles.display_name`. Sign-in uses email and password only (decision D10). Password rule: at least 8 characters with letters and numbers. Story: 10 to 500 characters, with a counter. Registration is reachable only with a code the server accepted, and the router sends anyone else back to the code screen. Also build forgot password and reset password so login is complete; the forgot-password message is the same whether or not the email has an account.
- **Screens:** story-based registration, login, forgot password, reset password.

### FA-4 US3 Create Hi Six post

As a user, I want to post under one of the six Hi Six themes so that I can express how I feel.

- **Create a post:** Given I am signed in, when I pick a theme, write a message and tap Post, then my post is saved and appears in my feed, and the same emotion is logged for today (D1).
- **Invalid message:** Given my message is empty or too long, when I tap Post, then I see a validation message and nothing is saved.
- **Own posts:** Given I have posted, when I open my profile, then I can see and delete my own post, and see how many likes it has. Deleting a post keeps its emotion log (D25).
- **Build notes:** one theme per post. Set a maximum length (proposed: 280 characters) and show a counter.
- **Screens:** create post, profile with my posts.

### FA-5 US4 Feed and emotion filters

As a user, I want a feed of posts that I can filter by emotion so that I see what matters to me.

- **View the feed:** Given I open the feed, when it loads, then I see posts and curated stories together, newest first, 20 at a time. A curated story shows as a FeelTok card with its title and no author, and has no like button (D22).
- **Filter:** Given I choose an emotion filter, when it applies, then only that emotion's items are shown, posts and curated stories alike (a story matches by its theme).
- **Empty feed:** Given there are no posts or none match, when I open the feed, then I see a friendly empty state that asks me to post.
- **Like a post:** Given I see a post, when I tap the heart, then my like is saved and the count updates; tapping again removes it (D23).
- **Build notes:** page the list (20 items at a time). Likes are built and saved in the database (D3, D23).
- **Screens:** home feed with filter, empty state.

### FA-6 US5 Happiness Calendar and Emotions Block

As a user, I want a calendar that shows the days I logged a happy emotion so that I can look back on my good days.

- **Logged days are marked:** Given I have logged emotions on some days, when I open the calendar, then those days are marked.
- **View a day:** Given I tap a marked day, when the day opens, then I see the emotions I logged that day in the Emotions Block.
- **No entries yet:** Given I have not logged any emotions, when I open the calendar, then I see an empty calendar with a prompt to log an emotion.
- **Delete a recent log:** Given I logged an emotion less than 5 hours ago, when I open that day, then I can delete it after confirming; after 5 hours the delete button is gone (D25).
- **Colour guide:** Given I tap the info icon on the day's entries or the Emotions Index, when the sheet opens, then I see the six emotions, their meanings and their colours (D24, D25).
- **Build notes:** month grid with previous and next month. Marked days use the colour of the day's emotion. The empty state shows the button "+ Log your first emotion", which opens the log-emotion screen.
- **Screens:** calendar with logged days, calendar empty state, log emotion.

### FA-9 US6 Emotions Index Dashboard

As a user, I want a dashboard showing how often I log each emotion so that I understand my emotional patterns.

- **Counts per emotion:** Given I have logged emotions, when I open the dashboard, then I see a count for each emotion.
- **Change the period:** Given I change the period to week or month, when it reloads, then the figures match the period.
- **No entries yet:** Given I have not logged anything, when I open the dashboard, then I see zeros and a prompt to log an emotion.
- **Build notes:** show the total logged, the current day streak and one bar per Hi Six theme, as in the Figma screen. Calculate counts in a database view or query, not in the widget.
- **Screens:** Emotions Index.

### FA-10 US7 Groups and chat

As a user, I want to create a group and chat in real time so that I can talk with several people at once.

- **Create a group:** Given I am signed in, when I name a group and add members, then the group is created and members can open it.
- **Real-time messages:** Given two members are in the same group, when one sends a message, then the other sees it within a few seconds without refreshing.
- **Access control:** Given I am not a member, when I try to open the group, then access is denied and I see no messages.
- **Build notes:** do a one-day spike first to prove Supabase Realtime works. This is the riskiest story. Include group info, edit group and a delete-group confirmation, as designed.
- **Screens:** chat list, create group, group chat, group info, edit group, delete-group confirmation, empty state.

### FA-11 US8 Super Admin panel

As the Super Admin, I want a panel listing users and their activity so that I can monitor the platform.

- **View users:** Given I am logged in as Super Admin, when I open the Users page, then I see all users with registration date and status.
- **Access control:** Given I am a normal user, when I try to open the admin panel, then access is denied and I see no admin data.
- **User activity:** Given I select a user, when their page opens, then I see their recent activity.
- **Build notes:** web only. Check the role on the server through Row Level Security, not only by hiding menu items. The database side is ready (D26): `admin_users()` and `admin_user_activity(uid)` return the data to a Super Admin only; the screens are still to be built. Stretch: create invite codes and add curated stories from the panel (the database already allows the Super Admin to do both).
- **Add a curated story (Super Admin):** Given I am a Super Admin, when I add a story with a title, text and theme, then it appears in everyone's feed under that theme, shown as a FeelTok card (D22). This scenario is built with the stretch screens.
- **Screens:** admin login, users list, user detail. These are not yet in Figma; draw simple wireframes first.

### Supporting screens that belong to no single acceptance criterion

| Screen | Build under | Priority |
| --- | --- | --- |
| Profile and edit profile | FA-3 | Should |
| Settings: notification settings, theme, log out confirmation, delete account | FA-3 | Could (log out and delete account are Should) |
| Notifications list | FA-12 (future) | Could; for now it shows three fixed FeelTok tips (D22) |
| Invite a friend | FA-13 (brought forward, D19) | Could |

## 8. Future backlog and out of scope

Four items from the customer's brief stay in the Product Backlog under a Future backlog epic. Do not build them in this release. Each has a one-line reason.

| Key | Item | Priority | Why it is deferred | Interim approach |
| --- | --- | --- | --- | --- |
| FA-12 | Push notifications | Could | Needs Firebase Cloud Messaging and device tokens; not needed to prove the core flow | The notifications screen shows three fixed FeelTok tips (D22) |
| FA-13 | Invite-a-friend | Could | The invite-only gate (FA-1) matters more than user-generated codes | Brought forward on 9 Dec (D19): each member has one single-use code from the Invite Friends screen. The Super Admin can still create codes |
| FA-14 | Integration with crowdfunding platforms | Won't | External integration with no value in the demo | None |
| FA-15 | Platforms to spread smiles | Won't | Out of the release scope | None |

Also out of scope: direct one-to-one messages (a two-person group covers it), social login, in-app payments, moderation tools beyond what the Super Admin panel shows, and any iOS App Store or Google Play release.

## 9. Non-functional requirements

These are targets for the demo build. They are proposals to agree as a team, not measured guarantees.

| Area | Requirement |
| --- | --- |
| Security | Row Level Security on every table with a policy for each. Invite codes verified on the server. Only the anon key in the app. The `service_role` key never appears in the app or in GitHub. Passwords handled only by Supabase Auth. |
| Privacy | The app holds personal, emotional content. Use made-up data in demos and tests. A user can delete their own account and posts. Mention data protection in the risk log. |
| Performance | Feed, calendar and index screens show content within 3 seconds on a normal mobile connection. Chat messages arrive within a few seconds. Feed loads 20 items at a time. |
| Reliability | Show a clear message when the network or Supabase is unreachable. Keep the Supabase project active before each demo, because free projects can be paused. |
| Usability and accessibility | Touch targets at least 44 pixels high. Text contrast readable on the green, yellow and grey surfaces. Every screen has loading, empty and error states. Plain language error messages. |
| Compatibility | Android 8 or newer, a current Chrome for the web build, a desktop browser for the admin panel. iOS is tested only if a Mac and device are available. |
| Maintainability | One folder per feature. Shared theme tokens instead of hard-coded numbers. `flutter analyze` clean. Small functions and short files. |
| Portability | A new teammate runs the app from the README using their own Supabase keys passed as build-time variables. |
| Evidence | Every story has Zephyr tests, Jira sub-tasks and a demo screenshot. |

**Software and hardware**

- Development: three laptops with at least 8 GB RAM (16 GB is better for the Android emulator) and about 20 GB of free disk. A Mac is needed only for iPhone builds.
- Testing: at least one real Android phone, plus the emulator and Chrome.
- End users: a current Android or iOS phone, or a modern browser; the admin panel needs a desktop browser.
- Tools: Flutter and Dart, VS Code, Supabase, GitHub, Jira with Zephyr, Reetro, Figma, Netlify for the web build.

## 10. Design system and screens

The designs live in Figma (file key `U3cveNB5WbCOArGOtNp7IT`). The major screens are designed and prototyped. The minor and sub-screens exist as reference images in the missing-screens pack and are being recreated in Figma. Build from the tokens below and keep them in one folder, `lib/core/styles/`, so all three developers produce the same look. Where Figma and Apple's Human Interface Guidelines disagree, the guidelines win (D13). The app follows them: it is built with Cupertino widgets (`CupertinoApp`, `CupertinoTextField`, `CupertinoButton`, `CupertinoAlertDialog`) and Cupertino icons. Any component used more than once is a shared widget.

**Design tokens (from the Figma file)**

| Token | Value |
| --- | --- |
| Font | Geist (variable). Weights: Regular 400 for body, Medium 500 for labels and tab labels, Semibold 600 for buttons and screen headings, Bold 700 for onboarding titles |
| Type scale (Apple HIG) | Onboarding titles 24 bold, screen headings 24 semibold, Body 17 (field text, onboarding subtitles), Headline 17 semibold (buttons), Subhead 15 (subtitles, labels, links), Footnote 13 (helper text, errors), Tab label 11 |
| Green (primary, active indicator, "+" button) | `#A2FD7B` |
| Yellow (accent) | `#FFD000` |
| Grey (surfaces, inputs background) | `#F0F0F0` |
| Red (errors, destructive actions) | `#FB1717` |
| Avatar pink | `#EBA1A1` |
| Input fields | Height 44, radius 20, 0.5 black stroke |
| Cards | Radius 8 |
| Floating bottom bar | 340 by 64, radius 40, icon and text label per tab, green "+" circle in the middle, green indicator under the active tab |
| Screen size used for design | 390 by 844 |

Spacing steps proposed for code: 4, 8, 12, 16, 24, 32. Radii: 8 (cards), 20 (inputs), 40 (bar).

**Screen inventory**

| Area | Screens | Story |
| --- | --- | --- |
| Start | Splash, three onboarding screens, enter invite code | FA-1 |
| Auth | Story-based registration, login, forgot password, reset password | FA-3 |
| Home | Feed with theme filter (action sheet) and green "+" button, create post, likes, loading, empty and error states, notifications bell | FA-4, FA-5 |
| Calendar | Logged days filled with the emotion's colour, Emotions Block card (centred empty state), day entries with delete and colour guide, log emotion with a Share to feed switch, Emotions Index with a colour guide | FA-6, FA-9 |
| Insights | Emotions Index with week and month toggle, total logged, streak, per-theme bars, opened from the Calendar screen | FA-9 |
| Groups | Group list, create group, group chat, group info, edit group, delete-group confirmation, empty state | FA-10 |
| Settings | Settings with profile card, edit profile, my posts, notification settings, themes (System, Light, Dark), log out confirmation, delete account confirmation | FA-3, FA-4 |
| Notifications | Notifications list with three fixed FeelTok tips, and an empty state (D22) | FA-12 |
| Invite | Invite Friends shows the member's own single-use code (D19) | FA-13 |
| Admin (web) | Admin login, users list, user detail | FA-11, still to be wireframed |

The bottom bar has four tabs: Feed (home), Calendar, Groups, Settings. Do not add other tabs.

**Design links**

- Figma prototype: https://www.figma.com/proto/U3cveNB5WbCOArGOtNp7IT/FeelTok?node-id=10-2&p=f&scaling=scale-down&content-scaling=fixed&page-id=0%3A1&starting-point-node-id=10%3A2
- Reference images for minor screens: the zip `FeelTok_missing_screens_2x.zip` (19 screens, 390 by 844 at 2x). Add it to `docs/design/` in the repo.

## 11. Technical architecture

FeelTok is one Flutter codebase that builds the mobile app and the web builds, talking to one shared Supabase project. The team chose Flutter because Person C knows it and a web build gives the lecturer a link with no install. Teammates are new to Flutter, so keep the structure simple and consistent.

```text
  Flutter app (Android, Web)          Flutter Web (Super Admin)
  lib/main.dart                       lib/main_admin.dart
        \                                  /
         \--- shared: theme, core, widgets ---/
                         |
                  supabase_flutter
                         |
   +---------------------+----------------------+
   |  Supabase project (one, shared)            |
   |  Auth | Postgres + RLS | Realtime | Storage|
   |  SQL functions / Edge Functions            |
   +--------------------------------------------+
```

| Concern | Choice | Notes |
| --- | --- | --- |
| Language and framework | Dart and Flutter (stable channel) | Check `flutter doctor` is clean |
| Backend | Supabase: Auth, Postgres, Realtime, Storage, Edge Functions | One shared project for all three students |
| State management | None yet; plain `ChangeNotifier` for auth state | Riverpod is still to be confirmed (D5, D11); keep one approach everywhere |
| Navigation | `go_router` | Route guards for signed-out, no-invite and admin cases |
| Admin panel | Flutter Web, second entry point `lib/main_admin.dart`, same repo | Decision D4. A second Netlify site builds it |
| Hosting | Netlify for the web builds, built from GitHub on every push; APK attached to a GitHub Release | Lecturer opens a link with no sign-up. Teammates can work in a GitHub Codespace (D21) |
| Local storage | `shared_preferences` | Remembers that onboarding was seen (D20). Added with approval |
| Source control | Git and GitHub, protected `main` | Section 13 |
| Testing | `flutter_test`, widget tests, `integration_test`, Zephyr for manual and acceptance tests | Section 14 |
| Design | Figma | Section 10 |
| Project management | Jira (Scrum), Zephyr, Reetro | Evidence for marking |
| Future | Firebase Cloud Messaging for push (FA-12) | Not in this release |

**Configuration and secrets**

- Pass the Supabase URL and anon key as build-time variables: copy `.env.example` to the git-ignored `.env` and run with `--dart-define-from-file=.env` (or pass `--dart-define` directly). `.env.example` has empty values. The app shows a setup message if the keys are missing.
- Never commit keys. The `service_role` key is used only in Supabase Edge Functions, never in Flutter code.

**Layering inside each feature**

- `data/`: Supabase calls and models.
- `domain/` (optional for this size): plain Dart rules, such as streak and count logic, so they can be unit tested.
- `screens/`: the screens of the feature, which read state and show it.
- `widget/`: widgets used only by that feature (for example `auth/widget/terms_notice.dart`). A widget used by more than one feature goes in `lib/widgets/`.

## 12. Data model and security

Use Supabase Postgres. Keep every change as a SQL migration file in `supabase/migrations/` so any teammate can rebuild the database and load the demo data. Turn on Row Level Security on every table.

| Table | Main columns | Used by |
| --- | --- | --- |
| `profiles` | `id` (same as the auth user), `display_name`, `story`, `role` (`user` or `super_admin`), `status`, `created_at` | FA-3, FA-11 |
| `invite_codes` | `code`, `created_by`, `used_by`, `status` (`unused`, `used`), `expires_at`, `used_at` | FA-1, FA-11 |
| `posts` | `id`, `author_id`, `theme` (one of the six), `body` (1 to 280 characters), `created_at` | FA-4, FA-5 |
| `post_likes` | `post_id`, `user_id`, `created_at` (primary key on both ids; D23) | FA-5 |
| `curated_stories` | `id`, `title`, `body`, `theme`, `published_at`, `created_by` | FA-5, FA-11 |
| `emotion_logs` | `id`, `user_id`, `log_date`, `theme`, `note`, `post_id` (optional; kept when the post is deleted), `created_at` (set by the database) | FA-6, FA-9 |
| `groups` | `id`, `name`, `created_by`, `created_at` | FA-10 |
| `group_members` | `group_id`, `user_id`, `joined_at` (primary key on both ids) | FA-10 |
| `messages` | `id`, `group_id`, `sender_id`, `body`, `created_at` | FA-10 |
| `device_tokens` (future) | `user_id`, `token` | FA-12 |

`emotion_logs` replaces the earlier idea of a `happy_moments` table. It needs a theme so the Emotions Index can count per Hi Six theme (decision D1).

**Invite-only enforcement.** Public sign-up must be off. Create users through a server function, so nobody can skip the invite step:

1. The app calls the SQL function `verify_invite_code(code)`, which returns true only for an unused, unexpired code.
2. On registration the app calls the Edge Function `register`. It checks the code again, creates the user with the admin API, inserts the profile with the story, and marks the code used, all in one step. A failed registration does not use up the code.
3. The app signs the user in with the new email and password.

**Row Level Security rules**

- `profiles`: any signed-in user reads name and story; only the owner updates their row; the Super Admin reads all.
- `posts`: signed-in users read; authors insert and delete their own.
- `post_likes`: signed-in users read; each person inserts and deletes only their own like (D23).
- `curated_stories`: signed-in users read; only the Super Admin writes.
- `emotion_logs`: the owner reads and adds their own and may delete one for 5 hours after logging it; nobody edits a log, and the app cannot set the logging time (D25). The Super Admin reads for the admin views.
- `groups`, `group_members`, `messages`: members only. Use a helper function `is_group_member(group_id)` marked `security definer` to avoid recursive policies.
- `invite_codes`: no direct access from the app; only the functions above and the Super Admin.
- Admin views: guarded by `is_super_admin()`, which checks `profiles.role` for `auth.uid()`.

```sql
create or replace function public.is_super_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from profiles where id = auth.uid() and role = 'super_admin');
$$;

create policy "read own logs" on emotion_logs for select using (user_id = auth.uid() or public.is_super_admin());
create policy "write own logs" on emotion_logs for insert with check (user_id = auth.uid());
```

**Server functions.** `verify_invite_code` (visitors), `complete_registration` (the register function only), `my_invite_code` (D19), `create_post` (post and its emotion log together, D1), `create_group` and `update_group`, `emotion_counts` and `emotion_streak`. Each has an explicit grant, because this project does not grant access automatically.

**Derived data.** Calculate counts per theme and the day streak in a SQL function or view, for example `emotion_counts(period)` and `emotion_streak()`, so the widgets stay simple and the logic can be tested.

**Seed data (all made up).** Three demo users (one Super Admin), five unused invite codes, a handful of posts and curated stories, and emotion logs spread over the last 30 days so the calendar and index look real in the demo.

**Free-plan limits.** A free Supabase project can pause after inactivity. Wake it before every demo and keep the migration files so it can be recreated.

## 13. Repository, branching and conventions

One GitHub repository, named `feeltok`, created by Person C. Each feature has its own folder so three people can work in parallel without constant merge conflicts, and each person's commits stay easy to see for the viva.

```text
feeltok/
  README.md  CLAUDE.md  PRD.md  .env.example
  lib/
    main.dart            (mobile and web user app)
    main_admin.dart      (Super Admin web entry point)
    app.dart             (root widget: theme and router)
    core/
      config/            (build-time environment values)
      storage/           (what the device remembers, such as onboarding seen)
      error/             (turns errors into plain-language messages)
      network/           (Supabase client)
      routes/            (route paths, router guards, home shell with the tab bar)
      styles/            (colours, Geist text styles, spacing, ThemeData)
    widgets/             (shared buttons, inputs, headers, alerts, bottom bar)
    features/            (each feature: data/ domain/ screens/ widget/)
      onboarding/  invite/  auth/  profile/
      feed/  posts/  calendar/  insights/
      groups/  admin/
  test/                  (unit and widget tests, mirrors lib/)
  integration_test/
  supabase/
    migrations/  seed.sql  functions/
  scripts/               (Netlify build, Codespaces run and Flutter install)
  .devcontainer/         (Codespaces setup)
  netlify.toml           (Netlify build settings)
  docs/
    design/  evidence/sprint1/  evidence/sprint2/
```

**Branching**

- `main` always runs and is protected: changes arrive only through a pull request with at least one review.
- One branch per story: `feature/FA-6-calendar`, `feature/FA-9-emotions-index`.
- Small pull requests, one story each. The description lists the Jira key, what changed, how it was tested and a screenshot.

**Commits**

- Start every message with the Jira key: `FA-6: add month grid for calendar`.
- Commit often. Do not commit generated files, keys or `.env`.

**Code conventions**

- Use the tokens in `core/styles/`, never hard-coded colours or font sizes.
- Put a widget in its feature's `widget/` folder if only that feature uses it, and in `lib/widgets/` if it is shared. Make a widget for any component used more than once. One widget per file.
- Every screen handles loading, empty and error states.
- Keep widgets small. Put Supabase calls in the `data/` layer, not in widgets.
- Run `flutter analyze` and `flutter test` before every commit.
- Write short comments that say why, not what. Each author must be able to explain their code at the viva.

**Pull request checklist**

- [ ] Acceptance scenarios in section 7 pass
- [ ] Tests written and passing, Zephyr cases linked
- [ ] No secrets in the diff
- [ ] Screens match Figma
- [ ] Jira key in the title
- [ ] README or docs updated if setup changed

## 14. Testing strategy and Definition of Done

Every story is tested twice: by manual acceptance tests in Zephyr that mirror the Given, When, Then scenarios, and by automated Flutter tests for the main logic. A story is Done only when both pass.

**Test layers**

| Layer | Tool | What it covers |
| --- | --- | --- |
| Acceptance (manual) | Zephyr Scale, three test cases per story | Every scenario in section 7, including negative cases |
| Unit | `flutter_test` | Streak and count logic, validation rules, theme mapping |
| Widget | `flutter_test` | Calendar grid, empty states, index bars, forms |
| Integration | `integration_test` | Invite code to registration to feed |
| Security | Zephyr plus SQL checks | Invite gate, group membership, admin role, Row Level Security |
| Regression | Zephyr cycle before each release | All cases re-run |

**How the tests are organised in Zephyr**

- Test cases live in folders per story, for example `FeelTok / US5 Happiness Calendar`. Each case is linked to its Jira story through the Traceability tab.
- One test cycle per sprint (`Sprint 1 – Test Cycle`, `Sprint 2 – Test Cycle`). Each case is executed and marked Pass or Fail, and a defect is raised and linked for every failure.
- Existing cases: FA-6 TC1 logged days are highlighted, TC2 empty state, TC3 tapping a logged day shows the Emotions Block; FA-9 TC1 period toggle updates the data, TC2 total and streak are correct, TC3 per-theme bars match the logs. Teammates write three cases each for FA-1, FA-3, FA-4, FA-5, FA-10 and FA-11.
- Export or screenshot every cycle result into `docs/evidence/`. Zephyr trials end, so export before the trial finishes.

**Definition of Ready** (a story may enter a sprint)

- Story sentence and Given, When, Then criteria written
- Story points and priority set
- Figma screens available, or a wireframe agreed
- Dependencies named

**Definition of Done** (a story may move to Done)

- [ ] Code is written and the feature works in the running app
- [ ] Merged to `main` through a reviewed pull request
- [ ] Acceptance scenarios pass in Zephyr and results are recorded
- [ ] Automated tests for the main logic pass; `flutter analyze` is clean
- [ ] Loading, empty and error states exist
- [ ] No secrets in the code; access rules tested where relevant
- [ ] Demo screenshot attached to the Jira story
- [ ] Product Owner accepted the story

Do not move a card to Done to improve a burndown chart. The sprint report must show the real state.

## 15. Sprint plan and timeline

As of 4 Dec, nothing is Done in Jira, so the plan has to be cut to what four working days can deliver. The board shows Sprint 1 (21 to 29 Nov) with five stories and 31 points and no completed work, and Sprint 2 (30 Nov to 8 Dec) with three stories and 26 points, not yet started. The team must complete Sprint 1, carry unfinished stories forward, and start Sprint 2.

| Sprint | Dates | Goal | Stories (points) |
| --- | --- | --- | --- |
| Sprint 1 | 21 to 29 Nov | Users can join, register, post and log emotions | FA-1 (5), FA-3 (8), FA-4 (5), FA-5 (8), FA-6 (5) = 31 |
| Sprint 2 | 30 Nov to 8 Dec | Dashboard, groups and chat, and Admin panel | FA-9 (5), FA-10 (13), FA-11 (8) = 26 |

**Priority order if time runs short** (cut from the bottom)

1. Must Have: FA-1, FA-3, FA-4, FA-5, FA-11 (34 points).
2. Should Have: FA-6, then FA-9 (5 points each).
3. Should Have: FA-10 groups and chat (13 points). Do the real-time spike early. If it fails, ship groups with refresh-on-open and say so in the README.

**Proposed day plan** (agree it at the next stand-up)

| Day | Plan |
| --- | --- |
| Fri 4 Dec | Repo, theme and navigation shell. Shared Supabase project, migrations and seed data. Jira clean-up, complete Sprint 1, start Sprint 2. Teammates write their Zephyr cases. |
| Sat 5 Dec | Tutorial feedback. FA-1 and FA-3 (A). FA-4 (B). FA-6 UI against seed data (C). FA-10 real-time spike (B). |
| Sun 6 Dec | FA-3 done. FA-5 feed (B). FA-6 data connected (C). FA-9 UI (C). FA-11 admin login and users list (A). |
| Mon 7 Dec | FA-9 data (C). FA-11 user detail (A). FA-10 groups and chat (B). Run Zephyr cycle. |
| Tue 8 Dec | Sprint 2 review and retrospective on Reetro. Final cycle. Burndown and board screenshots. Web build on Netlify and Android APK. |
| Wed 9 Dec | Buffer: bug fixes, README, zip, individual reports. |
| Thu 10 to Mon 14 Dec | Extra days: test with the team and the lecturer's codes, fix bugs, finish the evidence (Zephyr, Jira, burndown), reports and zip. Use them for testing and polish, not extra scope. |
| Tue 15 Dec | Submit. |
| Sat 19 Dec | Demo and viva. |

Stand-ups happen every day for 15 minutes and are recorded or noted by date. Sprint planning, review, retrospective and refinement evidence goes in `docs/evidence/`.

## 16. Risks, assumptions and open decisions

The full risk log is in `FeelTok_Risk_Log.xlsx`. These are the risks that most affect the build now.

| Risk | Likelihood | Impact | Mitigation |
| --- | --- | --- | --- |
| Two teammates are new to Flutter and Dart | High | High | Starter template with one finished example screen, small tasks, a 45-minute pairing session, use of this PRD with Claude Code |
| Sprint 1 produced no finished stories, leaving about four days for 57 points | High | High | Cut by priority (section 15), start with Must Have stories, record the slip honestly in the retrospective |
| Real-time chat takes longer than expected | Medium | High | One-day spike first; fallback to refresh-on-open |
| Generated code the author cannot explain at the viva | Medium | High | Small pull requests, authors review and explain every change, AI use acknowledged |
| Supabase free project pauses or hits limits | Medium | Medium | Wake it before demos, keep migrations and seed data in the repo |
| Secrets committed to GitHub | Low | High | `.env` ignored, `.env.example`, only the anon key in the app, secret scanning on |
| Merge conflicts between three developers | Medium | Medium | Feature folders, one branch per story, small pull requests |
| Submission date changes again | Low | Low | The date is 15 Dec; treat any further change as buffer |
| Zephyr trial ends before the evidence is exported | Medium | Medium | Export or screenshot every cycle straight after running it |
| Personal data in a sensitive emotional app | Low | High | Made-up data only, account deletion, privacy noted in the risk log |

**Assumptions**

- The lecturer accepts a web link and an Android APK for demos.
- All three students can use the same Supabase project and GitHub repository.
- The Figma designs are the agreed look for the customer.

**Open decisions** (record the answer here when settled)

| ID | Question | Recommended default |
| --- | --- | --- |
| D1 | Does a Hi Six post also create an emotion log? | Settled 9 Dec: yes. The `create_post` function saves the post and its emotion log together, linked by `emotion_logs.post_id`, using the phone's date. On the Log emotion screen, the "Share to feed" switch (shown for today only, off by default) posts the note too, so the note is then required. Deleting a post keeps its log (settled 9 Dec after a first try at deleting both: the log is the person's own record, see D25) |
| D2 | Are direct messages needed? | No; a group of two people covers it. Confirm with the lecturer |
| D3 | Are reactions on posts in scope? | Settled 9 Dec (D23): yes, a like, saved in the database |
| D4 | Admin panel as Flutter Web or React? | Settled 9 Dec: Flutter Web, in this repo, entry point `lib/main_admin.dart`, screens in `lib/features/admin/`. It is deployed as a second Netlify site from the same repo, with `FLUTTER_TARGET=lib/main_admin.dart` set in that site's environment variables |
| D5 | Final Flutter confirmation from all three students | Flutter, with the team's agreement recorded |
| D6 | Final submission date | Settled 9 Dec: 15 Dec |
| D7 | Which Zephyr edition does the lecturer expect, and is she added to Jira? | Ask the lecturer |
| D8 | Is a Theme (light and dark) setting required? | Settled 4 Dec (D16): yes. The app follows the device by default, and a Themes screen offers System, Light and Dark |
| D9 | Who builds the log-emotion screen? | Person C, under FA-6 |
| D10 | Registration fields and sign-in identifier | Settled 4 Dec: Figma fields (username, email, password, confirm password) plus a story field; sign in with email only |
| D11 | State management | Settled 4 Dec for now: no state-management package; plain `ChangeNotifier` for auth state. Revisit Riverpod (D5) when the team confirms |
| D14 | Mock backend while building UIs | Settled 8 Dec: the Supabase pieces are built. The build-time value `MOCK_BACKEND=false` uses Supabase; `true` (the default, used by tests) runs on made-up data. FA-1 and FA-3 can be marked Done only after testing with it set to `false` |
| D15 | Tab bar order and fourth tab | Settled 4 Dec: Feed, Calendar, Groups, Settings (Figma order). The Settings tab holds the profile card |
| D16 | Dark theme | Settled 4 Dec: colours come from a light and a dark palette; the choice is held in memory only, so it resets when the app closes. Remembering it needs the `shared_preferences` package, to be agreed first |
| D17 | Figma extras not in the data model | Settled 4 Dec: the Invite Friends screen was first built with a sample code (replaced by real codes in D19; Share copies the invite message because real sharing needs a package). Feed cards use the six Hi Six themes, not the Figma moods. Photos on posts and "Share with" are not built. The heart on a post is a screen-only like (D3) |
| D12 | Folder layout | Settled 4 Dec: the layout in section 13 (`core/styles`, `core/routes`, `screens/` and `widget/` per feature) replaces the earlier proposal |
| D13 | Apple HIG over Figma | Settled 4 Dec: Apple's iOS type scale and 44-point touch targets apply even where Figma differs. This adds Semibold and Bold weights to Geist and text labels to the tab bar |
| D18 | How the data model is used | 8 Dec (the likes part is replaced by D23): the feed reads a `feed_items` view (posts and curated stories) in pages of 20. Groups are created and edited through the `create_group` and `update_group` functions. Likes stay on the phone and unread group counts are not tracked, because neither is in the data model. If a group creator deletes their account, the group stays but nobody can edit or delete it from the app |
| D19 | Member invite codes (FA-13 brought forward) | Settled 9 Dec: each member has one invite code at a time, created by the `my_invite_code()` function the first time they open Invite Friends. It works once and expires after 7 days. When it is used or has expired, opening the screen creates a new one. The code is linked to its creator in `invite_codes.created_by`. Members cannot read the `invite_codes` table. Push notifications and the other future items are unchanged |
| D20 | Onboarding shows once | Settled 9 Dec: the three onboarding screens show only the first time the app is opened on a device. The device remembers this with the `shared_preferences` package (added with approval). After that, and after logging out or deleting an account, a signed-out visitor opens on the sign-in screen, which links to "Enter invite code". Reaching the last onboarding page or signing in counts as seen |
| D21 | Hosting, Codespaces and the demo label | Settled 9 Dec: the web app is hosted on Netlify, built from the GitHub repo on every push, with the Supabase URL and anon key set as Netlify environment variables. Teammates can work in a GitHub Codespace (`.devcontainer`) with the same values as Codespaces secrets, so `.env` is never shared or committed. While the app runs on made-up data it shows a red "DEMO DATA" ribbon, so it cannot be mistaken for the real backend |
| D22 | Curated stories in the feed | First settled 9 Dec as "moved to Notifications", then reversed the same day: the feed reads the `feed_items` view (member posts and curated stories) newest first, 20 per page, and the emotion filter applies to both. A curated story is a FeelTok card with its title, no author and no like button. Rows without an author are not skipped. The three FeelTok tips stay in Notifications as the interim for FA-12. The seed creates three curated stories. A feed with no posts and no stories shows an empty state that asks the user to post |
| D23 | Likes saved in the database | Settled 9 Dec: replaces the screen-only like in D3, D17 and D18. A member can like a post once and take the like back; the `post_likes` table holds one row per person per post, and the feed shows the count and whether the signed-in person liked it. Everyone signed in can see the counts, not who liked. A member's own My Posts list shows the count. Deleting a post or an account removes its likes |
| D24 | Colours for the six themes | Settled 9 Dec: a logged day on the calendar is filled with its emotion's colour (the most recent emotion when a day has several). Love is pink, Gratitude yellow, Apology light blue, Appreciation orange, Mindfulness lavender and Thank you green. Figma only defines yellow, so the other colours are new and all take black text |
| D25 | Deleting emotion logs, and the colour guide | Settled 9 Dec: a person can delete an emotion log for 5 hours after logging it, to undo a mistake. After that it stays, so the calendar and Emotions Index stay an honest record. The database enforces the window (a delete rule on `created_at`), and the app cannot set the logging time or edit a log. A log is deleted from the day's entries, with a confirmation, and shows the time left. Deleting a post never deletes its log. An info icon on the Emotions Index and on the day's entries opens a sheet that explains the six emotions and their colours (D24); the Emotions Index bars use the same colours |
| D26 | Super Admin groundwork | Settled 9 Dec: the database functions `admin_users()` (all users with registration date, status, post and log counts, last activity) and `admin_user_activity(uid)` (a person's 30 latest posts and emotion logs) refuse anyone who is not a Super Admin. Private group messages are never returned. A Super Admin is made by setting `profiles.role` in the database (the app cannot). `lib/main_admin.dart` and a placeholder `AdminApp` exist; the screens are built under FA-11 |

## 17. Build order and instructions for Claude Code

Build in the order below. Finish and test each step before starting the next. Each student runs Claude Code on their own story branch and only changes their own feature folder, plus shared files when the step says so.

**Build order**

| Step | Work | Owner | Done when |
| --- | --- | --- | --- |
| 0 | Foundation: theme tokens, router with guards, Supabase client, bottom bar with four tabs, `.env.example`, CI that runs `flutter analyze` and `flutter test` | C | The app runs in Chrome with the Figma look and empty tab screens |
| 1 | Supabase schema, Row Level Security, functions and seed data as migrations | A and C | A teammate rebuilds the database from the migrations |
| 2 | FA-1 invite code, splash and onboarding | A | Section 7 scenarios pass |
| 3 | FA-3 registration, login, logout, forgot and reset password | A | Section 7 scenarios pass |
| 4 | FA-4 create post, then FA-5 feed and filters | B | Section 7 scenarios pass |
| 5 | FA-6 calendar, Emotions Block and log emotion | C | Section 7 scenarios pass |
| 6 | FA-9 Emotions Index | C | Section 7 scenarios pass |
| 7 | FA-11 admin login, users list, user detail | A | Section 7 scenarios pass |
| 8 | FA-10 groups and chat, after a real-time spike | B | Section 7 scenarios pass |
| 9 | Polish, README, web build on Netlify, Android APK, evidence folders | All | The lecturer can open the link and the README is accurate |

Steps 5 and 6 depend on sign-in. Until FA-3 is merged, work against an `AuthRepository` interface with a development stub that returns a fixed demo user, and replace it when auth lands.

**Rules for Claude Code**

1. Read this PRD and `CLAUDE.md` first. Work on one story at a time and name the Jira key in the branch, commits and pull request.
2. Follow the acceptance criteria in section 7 exactly. If something is unclear or conflicts with Figma or Jira, ask before building.
3. Use the design tokens in section 10 and the folder layout in section 13. Do not hard-code colours, sizes or fonts.
4. Handle loading, empty and error states on every screen.
5. Write tests with the code: unit tests for logic, widget tests for screens, and update the Zephyr cases when behaviour changes.
6. Run `flutter analyze` and `flutter test` before saying a task is finished.
7. Keep changes small and readable. Explain each change in plain language so the student can defend it at the viva.
8. Do not add packages, change the architecture or touch another student's feature folder without asking.
9. Never write secrets into files. Use `--dart-define` or `.env`, and keep the `service_role` key out of Flutter code.
10. Use made-up data only.
11. Do not build anything from section 8 (future backlog).
12. Finish by listing what changed, how to run it, what was tested and what is left.

**Starter prompt for a new Claude Code session**

> Read `PRD.md` and `CLAUDE.md`. I am Person C and I own FA-6 (Happiness Calendar) and FA-9 (Emotions Index). We are on step 5. Create the branch `feature/FA-6-calendar`, build the calendar screens from section 7 and section 10 using the theme tokens, add widget tests, and run `flutter analyze` and `flutter test`. Explain each file you add. Ask me before adding any package.
