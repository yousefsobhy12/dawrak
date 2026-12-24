# Dawrak — دورك

Clinic appointment booking app built with Flutter. Patients browse
specialties and doctors, see real available slots, and book, cancel,
or reschedule appointments with double-booking prevented in the
database.

## Status

Session 1 (setup): project structure, warm light theme and soft
neutral dark theme, Arabic (فصحى) and English with full RTL/LTR,
hybrid typography (Noto Kufi Arabic headings, IBM Plex Sans Arabic
body, Bricolage Grotesque English and numbers), and email/password
auth with 6-digit verification codes for sign-up confirmation and
password reset — no confirmation links. Browsing doctors, real
slots, and booking arrive in the following sessions.

## Stack

- Pragmatic Clean Architecture with Cubit (flutter_bloc) and
  fpdart `Either` failures
- go_router with an auth guard, get_it for dependency injection
- Supabase for auth and (in later sessions) the database, with row
  level security protecting user data
- shared_preferences for persisted theme and language choices

## Running

The app reads its Supabase settings from two dart-defines named
SUPABASE_URL and SUPABASE_PUBLISHABLE_KEY, supplied at run time from
your own Supabase project settings. They are never hard-coded and
never committed. Only the publishable (anon) key belongs in the
client; row level security protects the data.

Without those defines the app still launches: every screen renders,
auth actions report that the service is not configured yet, and the
app can be browsed as a guest. A plain `flutter run` is enough for
that visual check.

## Tests

`flutter analyze` and `flutter test` cover the auth cubit, input
validators, backend error mapping, persisted preferences, and widget
rendering in Arabic RTL and English LTR, light and dark, including
the floating navigation bar's selected-state colors.
