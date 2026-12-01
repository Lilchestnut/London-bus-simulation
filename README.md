# Request Stop · London bus simulation

A short browser simulation used as a research instrument for the question:

> **How do first-time visitors work out the rules of taking a bus in London?**

Testers play a first-time visitor who has just arrived at Liverpool Street Station and needs to take a bus to their hotel. Nothing tells them that London buses only stop if you signal. The game records what they do — where they walk, whether they read the stop sign, when and where they raise a hand — so behaviour can be compared across testers and, later, across design versions.

Part of the *Making as Enquiry: Experimenting & Iterating* unit, UAL London College of Communication. Artwork by Louisa.

## Play

- **Tester link:** `index.html` (live at https://lilchestnut.github.io/London-bus-simulation/), which needs a computer with a keyboard. The tester sees a consent screen and one screening question, then the game, then two optional questions.
- **In-person session:** `index.html?mode=in-person`. This adds a *New session* button and the facilitator summary.
- **Practice run:** `index.html?mode=in-person&practice`. Nothing is saved.
- **Results (researcher only):** `results.html`. You log in with an emailed link.

Controls: arrow keys to walk, Space to raise a hand or read the stop sign.

## How the data works

- **Hosting:** static files on GitHub Pages, with no build step.
- **Storage:** a [Supabase](https://supabase.com) Postgres database (`supabase/setup.sql`).
  - Visitors never read the table. They can only call two functions:
    - `submit_session(jsonb)` saves a finished session and returns the next tester number (P01, P02…).
    - `add_answers(...)` attaches the two end-of-session answers, and only within an hour of saving.
  - Row level security limits reading and deleting to the researcher's email.
  - The publishable key in `config.js` is designed to be public. It can't read data.
- **Recorded:** timings, key events, position-based zones, a screening answer and optional free-text answers.
- **Not recorded:** names, emails, IP-based location, audio or video.

Example analysis queries are in `supabase/analysis.sql`.

## Versions

| Version | What the tester has | Status |
|---|---|---|
| A | The street, the shelter and the real stop sign (opened with the "i" icon) | Testing |
| B | A Google Maps-style phone screen (planned) | Planned |

## Credits

Code written with help from Claude (Anthropic). Supabase client: `@supabase/supabase-js` 2.118.0 (MIT), included in `vendor/`.
