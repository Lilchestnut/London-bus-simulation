# 05 · The simulation ("Request Stop")

## What it is now

A top-down browser simulation of a London bus stop, drawn in Louisa's artwork. **Version A is the research baseline.** It's still being improved as numbered builds (A 1.0, A 1.1…), each saved as a playable snapshot; see `docs/versions.md`. It shows the street as it is today (the real stop sign, no extra help) and records how testers cope.

## Tester flow (`index.html`)

1. **Consent card ("Before you start"):** "UAL design research project. It records: in-game activities; answers typed at the end. Does not record: any personal information. Completely anonymous and voluntary." Button: **I agree**.
2. **Screening question:** "Have you taken a bus in London before?" (Never / A few times / Regularly).
3. **Welcome card 1:** "Imagine you are a **first time visitor** arriving at **Liverpool Street Station** after taking the Tube from the airport…"
   - The tube drawing crosses the card at a steady 3.7 s and disappears into the tunnel.
   - "Press **Space** to continue →" fades in 1.5 s later.
4. **Welcome card 2:** "You need to take a bus to your hotel – **Hyde London City**".
   - At 1.8 s this line slides up (1.2 s).
   - At 3 s, "Please imagine how you would take a bus in real life" fades in (1.2 s).
   - At 6.5 s "Press Space to continue →" fades in (same quiet style as card 1; it was a blue "Press Space to start" button until A 1.1).
   - **From A 1.3, Space fast-forwards:** on either card, Space moves on straight away, without waiting for the tube animation or the fades. (Until A 1.2, Space only worked once the prompt had appeared.)
   - A light grey ← (or the left arrow key) goes back.
5. **Tutorial room (from A 1.1; layout from A 1.3):** a plain white screen with a small sign, the visitor, and the actions bar along the bottom (1 Jump, 2 Yell, 3 Wave, 4 Squat, Space Open / interact, arrows to walk).
   - Testers walk around and try the actions. Nothing here is scored.
   - Near the sign, the blue "i" appears. Space opens it: a grey cover tints the screen, and a white board says "Press Space to start simulation". The actions bar stays visible.
   - Space again starts the street. Esc closes the sign again.
6. **Game:** the task bar reads "Your task · Take the bus to your hotel". From A 1.3, the row of action keys from the tutorial sits underneath (without the "Actions" label), so testers don't need to remember them. The visitor can't walk below the bar.
7. **End:**
   - The title is "You got on the bus" or "Session ended".
   - Two optional questions follow: what made you raise your hand (or not)? Did you read the sign, and why?
   - Then a thank-you message.

## Game rules (Version A)

- **Walking:** speed 283 world px/s. The luggage hovers behind the visitor with a slight delay.
- **Collisions:** only the wall under the shelter's left edge and the stop post are solid. The visitor can walk under the shelter roof (it turns see-through).
- **Bystanders:** 3–4 dark grey figures (the visitor drawing, tinted), placed at random around the stop.
  - They never overlap, never stand under the roof or next to the post, and never block the start.
  - Bumping into one nudges it slightly (max 14 px), and each bump is logged.
- **Stop sign:** a blue "i" icon appears near the post (within 230 px). Space opens Louisa's sign panel over a darkened street; Space or Esc closes it.
- **Actions (from A 1.1):** several actions, so the hint doesn't give the answer away. Only Wave can stop a bus.
  - **1 Jump:** a small hop.
  - **2 Yell:** yell marks appear beside her head, on the side she faces, while the key is held (from A 1.3; before that they showed for about a second).
  - **3 Wave:** hold to keep the hand up (Louisa's wave_v2 drawing).
  - **4 Squat:** hold to stay down. She can't walk while squatting.
  - **Space:** opens the stop sign when she's near the post. Pressed anywhere else, it does nothing (but it's logged).
  - **P Push (hidden):** not shown anywhere. A short two-frame push (shove_1, shove_2). A bystander just in front of her tips over and stays lying on their side for the rest of the session.
- **Signalling:** a raised hand (Wave, key 3) only stops the bus inside the **waving area**. Raised hands outside it are logged as "outside the waving area".
  - **The waving area (from A 1.3):** the strip of pavement beside the kerb, from the foot of the stop post down to just past the bottom of the shelter. Until A 1.2 it was wider (reaching under the shelter roof) and started higher, level with the top of the post.
  - **Rules (from A 1.3).** A wave flags the bus only if all of these hold:
    - the hand went up **facing the road**, and she is still facing it;
    - she is **inside the waving area**. She can raise her hand outside it and walk in with it still up;
    - the bus was **already on screen** when the hand went up. A hand raised before the bus appears doesn't count, even if held. She has to lower it and wave again once the bus is in view.
  - The bus decides at the same point as before (about halfway up the screen). If no valid wave has happened by then, it passes.
- **Buses:** no route numbers in Version A (every bus is the right bus).
  - A bus that isn't signalled in time passes by.
  - A signalled bus pulls in, opens its doors for a limited time, then leaves.
  - Boarding means holding → at the kerb within a door.
- **Cars:** they keep a gap from the car in front and never overlap.

## Data recorded per session

- **Who and where:** tester number (P01, P02…, assigned when saved), source (remote / in-person), screening answer.
- **Outcome:** result, success, total time.
- **Behaviour:** buses passed, hand raises, hand raises away from the stop, time of first hand raise, sign opens, sign reading time, boarding door, bumps, number of bystanders.
- **From A 1.3, in the event log:** when each bus came into view, and for every raised hand whether it was in the waving area, facing the road, and with a bus in view.
- **From A 1.1, in the event log:** time in the tutorial and which actions were tried there; every jump, yell, squat (with how long), push and person knocked over; Space pressed away from the sign. The facilitator summary also counts these.
- **Answers and log:** the two answers, plus a full event log with timestamps.
- **Never recorded:** names, emails, audio, video, IP-based location.

## Modes and links

- **Remote testers:** https://lilchestnut.github.io/London-bus-simulation/
- **In person:** `…/?mode=in-person` (adds a New session button and a facilitator summary and log).
- **Practice, not saved:** `…/?mode=in-person&practice`
- **Results, Louisa only:** `…/results.html`
  - Email login link; summary stats and table.
  - Per-tester details: answers and log.
  - CSV download and delete.
  - Tester numbers: the highest saved + 1, so deleting the latest frees its number.

## Data security (Supabase, `supabase/setup.sql`)

- **Table and access:** a `sessions` table with row level security. Visitors have no direct access; they can only call `submit_session(jsonb)` and `add_answers(...)` (answers only within 1 hour of saving).
- **Owner only:** reading and deleting are limited to Louisa's email.
- **Free plan pausing:** the project pauses after about a week without activity. Data is kept; wake it from the dashboard before testing.

## Why a coded simulation instead of paper (LO2 rationale)

Paper couldn't recreate **timing**, which is the core of the problem: a bus arrives and you have seconds to act. The simulation:
- measures *behaviour*, not opinions;
- repeats the exact same situation for every tester;
- changes one thing at a time (sign, app guidance) and compares against the baseline;
- is safe (no real missed bus, no stepping into the road).

**Limit:** it's easier than real life. Testers get a bird's-eye view of the whole street, with no crowds, noise or time pressure. Key findings are confirmed with real-world observation.

Known limitations to discuss in the reflection:
- game skills mixed up with bus knowledge;
- the single action button could hint at the answer (A 1.0). From A 1.1 there are four actions plus a tutorial, though the actions bar itself still tells testers that waving exists;
- classmates aren't true first-time visitors;
- small numbers of testers;
- the facilitator's influence;
- testers learning from each other;
- the game covers only hailing and boarding.

## The story: "I thought this was my prototype; it turned out to be my research"

1. **The plan:** paper prototypes were too rough to test the moment of catching a bus, so Louisa built a browser simulation as her prototype.
2. **What she made:** versions with her artwork, the waving area, bystanders and data logging.
3. **The realisation:** tutor feedback pointed out that Version A shows the street *as it is today*. It tests the problem, not a solution.
4. **The reframe:** the simulation became the research instrument, a repeatable baseline that every later design can be compared against.
5. **What it changed:** the focus moved from building the world to designing one intervention (guidance in the app visitors already use), with a way to prove whether it helps.

Pair it with a diagram of the stages she *thought* there were next to the stages there *actually* were.

## Version history (short)

1. **v0–v2:** canvas sketch, then a sketch-style look with saved results. Versions A/B/C then compared no info, real sign info and a how-to guide.
2. **v3:** Louisa's artwork; route numbers removed; A/B only.
3. **v4 (Claude-hosted artifact):** set-up page, tester numbering, in-game task bar, bystanders, waving area.
4. **GitHub version (current):** Supabase saving, consent, screening question, timed intro, tube animation, remote testing.
