# Version log

**How versions work:**
- **Letters (A, B, C…)** are *different designs* that get compared in testing, e.g. Version B with the approaching-bus alert.
- **Numbers (A 1.0, A 1.1…)** are *updates to the same design*: new features, fixes, tweaks.

The live game (`index.html`) is always the newest build. Every finished build is saved as a playable snapshot in `archive/`, so earlier versions stay on record.

## Steps for each update to the base game

1. **Before changing anything:** copy the current `index.html` into `archive/A-<current>/index.html`, changing its file paths to `../../`, and label it in Git (`A-<current>`).
2. **Make the changes** in `index.html`.
3. **Raise the build number:** `const SIM=` in `index.html` goes up by 1, and the build is added to `BUILDS` in `results.html`. Every saved session then records which build the tester played.
4. **Add an entry below.**

Only compare test results from the same build. A session saved on A 1.0 and one saved on A 1.1 played slightly different games.

---

## A 1.0 · 4 Dec 2026 · build 4

- **Snapshot:** `archive/A-1.0/`, online at https://lilchestnut.github.io/London-bus-simulation/archive/A-1.0/. Git label: `A-1.0`.
- **What it is:** the street as it is today (the real stop sign, no extra help).
- **Contents:**
  - consent card and screening question;
  - two timed welcome cards with the tube animation;
  - the game, with 3–4 bystanders, a waving area, the stop sign panel and no route numbers;
  - two optional questions at the end;
  - saving to Supabase.
- **Testers on this build:** none yet.

## A 1.1 · in development · build 4 → 5 when the first change lands

- **Planned:** new features to the base simulation (to be listed here as they're added).
