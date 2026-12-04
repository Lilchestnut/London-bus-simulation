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

## A 1.3 · 4 Dec 2026 · build 7 · test version, not live yet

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

- **Snapshot of the previous build:** `archive/A-1.1/`, online at https://lilchestnut.github.io/London-bus-simulation/archive/A-1.1/.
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
