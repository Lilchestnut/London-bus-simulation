# Version log

**How versions work:**
- **Letters (A, B, C…)** are *different designs* that get compared in testing, e.g. Version B with the approaching-bus alert.
- **Numbers (A 1.0, A 1.1…)** are *updates to the same design*: new features, fixes, tweaks.

The live game (`index.html`) is where all work happens. **Small changes don't need a new version.** A new version is only saved at moments that matter for your evidence.

## Everyday changes (no new version)

- Change `index.html` directly: new features, fixes, tweaks.
- Add one line to **Changes since the last saved version** (just below), so nothing is forgotten.
- Don't raise the build number, and don't make a snapshot.

## When to save a new version

Save a version only when:
1. **you're about to test with real people** and anything has changed since the last saved version (so their results are labelled with exactly what they played); or
2. **you want to keep a milestone** for your process book, e.g. before a big change.

Practice runs don't count: test your own changes as much as you like with `?practice`.

To save, just ask Claude: **"Save a new version."** That means:
1. raise the build number (`const SIM=` in `index.html`, and add it to `BUILDS` in `results.html`);
2. copy the game into `archive/A-<number>/index.html`, changing its file paths to `../../`, and add a button for it in `results.html`;
3. move the "Changes since the last saved version" list into a new entry below, with the date and why.

Only compare test results from the same build.

## Changes since the last saved version

- (none yet)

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

## A 1.3 · 4 Dec 2026 · build 7 · live from 9 Dec 2026

- **Snapshot of the previous build:** `archive/A-1.2/`.
- **Changes to the tutorial:**
  - The actions bar shows from the first frame, so testers can read the keys and try them before opening the sign.
  - The black frame is gone: the tutorial is a plain white screen. When the sign opens, the grey cover reaches the screen edges.
- **Changes to the street:**
  - The task bar now has the row of action keys underneath "Your task" (Louisa's actions drawing, without the "Actions" label). The visitor stops just above the taller bar.
- **Waving rules** (prompted by a test run where waving didn't seem to stop the bus):
  - The waving area is now the strip beside the kerb, from the foot of the stop post to just past the bottom of the shelter. Before, it was wider and started higher.
  - A wave counts only if it's toward the road, inside the area (walking in with the hand up counts), and started once the bus is already on screen. A hand raised before the bus appears doesn't count until she waves again.
  - The log now notes when each bus comes into view, and whether each wave faced the road and had a bus in view.
- **Welcome cards:** Space now moves on straight away, without waiting for the animation and fades.
- **Yell** now lasts while key 2 is held and disappears when it's released (it showed for about a second before). The log records how long each yell lasted.
- **Compare with care:** the waving area, the waving rules and the taller task bar all change how hard it is to stop a bus, so A 1.3 results shouldn't be pooled with A 1.0–1.2.
- **Testers on this build:** none yet.

## A 1.2 · 4 Dec 2026 · build 6

- **Snapshot:** `archive/A-1.2/`, online at https://lilchestnut.github.io/London-bus-simulation/archive/A-1.2/. (A 1.1 is at `archive/A-1.1/`.)
- **Change:** the tutorial now starts as Louisa drew it: an empty white room with the frame, the sign and the visitor. The grey cover, white board, "Press Space to start simulation" and the actions bar only appear once the sign is opened.
- **So:** testers see the action keys only after they've found and opened the sign. The street game is unchanged from A 1.1.
- **Testers on this build:** none yet.

## A 1.1 · 4 Dec 2026 · build 5

- **Why:** early testers said they wasted time guessing the controls, especially people who don't play games. A hint was needed that doesn't give away "wave" as the answer.
- **Changes:**
  - **Tutorial room** between the welcome cards and the street, made from Louisa's tutorial drawings: walk, try the actions, open the sign, then Space starts the simulation.
  - The second welcome card's blue "Press Space to start" button is now the quiet "Press Space to continue →", matching the first card.
  - **New actions:** 1 Jump, 2 Yell, 3 Wave (new wave_v2 drawing), 4 Squat. Waving moved from Space to key 3; Space now only opens the sign.
  - **Hidden action P (Push):** not in the actions bar or the tutorial. Pushing a bystander tips them over.
  - The visitor uses Louisa's updated drawing (visitor_v2); bystanders are the same drawing in grey.
  - **New log entries:** tutorial time and actions tried, jumps, yells, squats, pushes, people knocked over, Space pressed away from the sign. No database change: these go into the saved event log.
- **New artwork in `assets/`:** visitor-v2, wave-v2, squat, yell, shove-1, shove-2 and the tutorial-* pieces (white backgrounds removed). The A 1.0 artwork is kept unchanged, because the A 1.0 snapshot still uses it.
- **Compare with care:** waving moved from Space to key 3, so hand-raise timing on A 1.1 isn't directly comparable with A 1.0.
- **Testers on this build:** none yet.
