# 07 · Separate work sessions

Start one Claude Code session per section, so each conversation stays focused. Every session reads `CLAUDE.md` automatically. Paste the starter prompt to point it at the right files.

Writing work (insights, process book text) can happen in Claude Code too, as Markdown files in `docs/`. A normal Claude chat or Project is also fine for that: upload the `docs/` files there.

---

### 0 · Adding features to the base game
> Read docs/versions.md and docs/05-simulation.md. I want to add [feature] to the base simulation. This is an everyday change: add it to index.html and note it under "Changes since the last saved version" (no new version). Test it in Playwright and push.
>
> When I'm ready to test with people, I'll say "Save a new version".

### 1 · Baseline testing and results
> Read docs/05-simulation.md and docs/versions.md. Only compare sessions from the same build. Help me run and analyse baseline sessions: check the live site and results page work, then once I have sessions, use supabase/analysis.sql to summarise what testers did. Write the findings to docs/08-baseline-findings.md.

### 2 · Insights and How Might We
> Read docs/02-research.md and docs/03-insights-and-hmw.md. Help me refine the insights using my baseline findings (docs/08-baseline-findings.md if it exists) and choose one opportunity to design for. Update docs/03-insights-and-hmw.md.

### 3 · Google Maps design rounds
> Read docs/04-design-iterations.md. I'm working on Round [1/2/3] of the bus-guidance design. Help me plan the screens, the test script and the iteration log for this round. Save the log as docs/rounds/round-N.md.

### 4 · Simulation Version B (only after the Figma design is settled)
> Read docs/05-simulation.md and docs/04-design-iterations.md. Add Version B behind ?version=B without changing Version A: numbered buses, plus a phone the visitor can take out showing my exported Figma screens (in assets/phone/). Log phone use. Update results.html to compare A and B.

### 5 · Process book
> Read docs/06-process-book-plan.md and all docs. Help me draft the process book section by section in docs/process-book/, in British English, with captions and annotations suggestions for each image.

### 6 · Code tidy-up (optional, do once, before session 4)
> Split index.html into css/style.css, js/game.js, js/intro.js and js/save.js without changing behaviour. Test in Playwright that the full tester flow is identical, then push.

### 7 · City guide app ("Choose your city…")
> Read docs/08-city-guide-app.md and look at docs/mockups/city-guide-01-choose-city.png. Build screen 1 in a new city-guide/ folder as a phone-sized web prototype: start with the empty teal background, the bus drives in and stops in the middle, then after a short pause "Choose your city…" and the select bar fade in. I'll upload the bus, smoke and shadow PNGs. Test it in Playwright and push.
