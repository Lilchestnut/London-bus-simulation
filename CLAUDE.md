# Request Stop · project context for Claude

Louisa's project for **Making as Enquiry: Experimenting & Iterating** (BA User Experience Design, Year 2, UAL London College of Communication, exchange student).

- **Enquiry question:** *How do first-time visitors work out the rules of taking a bus in London?*
- **Deliverable:** one portfolio/process book PDF (max 200 MB) on Moodle.
  - Due **Thu 4 Feb 2027, 15:00 GMT**.
  - Louisa's own target is mid-January 2027.
- **Portfolio use:** the work should also stand as an industry-quality UX case study. Her career interests are fintech/payments, service design, and hardware/interaction.

## Always

- Write in **British English** (colour, organise, centre, programme).
- Be clear and plain. Louisa is a designer, not a developer: explain code changes in design terms.
- **Versions:**
  - Letters (A, B…) are different designs that get compared in testing.
  - Numbers (A 1.0, A 1.1…) are updates to the same design.
  - **Small changes don't need a new version.** Edit `index.html` and add one line under "Changes since the last saved version" in `docs/versions.md`. Don't raise the build number or make a snapshot.
  - Save a new version only when Louisa asks ("save a new version"), or before testing with real people if anything changed since the last saved version. The steps are in `docs/versions.md`.
  - Never edit anything inside `archive/`.
- Use Louisa's own artwork in `assets/`. Never redraw her characters or art.
- Headings use Baskerville bold (`Libre Baskerville` fallback); body text is Inter.
- Never put personal data (names, emails) in the public repo. Her login email lives only in her own copy of the database script.

## Read these for background

| File | What's in it |
|---|---|
| `docs/01-brief-and-assessment.md` | Brief, learning outcomes, tutor feedback, overall plan |
| `docs/02-research.md` | Pivot story, fieldwork, evidence, persona, task scenario, stop sign contents |
| `docs/03-insights-and-hmw.md` | Draft insights and How Might We questions |
| `docs/04-design-iterations.md` | The Google Maps bus-guidance design rounds and how to test them |
| `docs/05-simulation.md` | How the simulation works, its data, and the "prototype → research" story |
| `docs/06-process-book-plan.md` | Process book structure, references, patterns and principles |
| `docs/07-claude-code-sessions.md` | Suggested separate work sessions, with starter prompts |
| `docs/versions.md` | Version log and the steps for saving each build |
| `docs/08-city-guide-app.md` | Original brief for the "Choose your city…" app (now its own project, `bus-rules-guide`) |

## Repo map

- `index.html`: the simulation that testers play (consent → screening question → intro cards → game → end questions).
  - `?mode=in-person` adds facilitator controls.
  - `&practice` saves nothing.
- `results.html`: Louisa's private results page (email login link through Supabase).
- `archive/`: playable snapshots of earlier builds (e.g. `archive/A-1.0/`). Never edit these.
- `config.js`: Supabase project URL and publishable key. These are safe to be public.
- `supabase/setup.sql`: database tables, security rules and functions. `OWNER_EMAIL` is a placeholder here.
- `supabase/analysis.sql`: example analysis queries.
- `assets/`: Louisa's artwork, with white backgrounds removed.
- `vendor/`: a pinned Supabase client (2.118.0).

## Hosting and testing

- **Live site:** https://lilchestnut.github.io/London-bus-simulation/ (case-sensitive: capital L). It's hosted on GitHub Pages from `main` and redeploys about a minute after a push.
- **Before pushing:** test changes in a headless browser (Playwright) and check for console errors.
- **Database:** testers can only *add* sessions; only Louisa's email can read or delete them.
