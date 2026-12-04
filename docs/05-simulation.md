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
   - At 6.5 s the "Press Space to start" button fades in.
   - A light grey ← (or the left arrow key) goes back.
5. **Game:** the task bar reads "Your task · Take the bus to your hotel". Controls are not shown (testers find them; arrow keys walk, Space raises a hand or reads the sign).
6. **End:**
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
- **Signalling:** a raised hand only stops the bus inside the **waving area** (the strip between the shelter and the kerb, beside the post). Raised hands outside it are logged as "outside the waving area".
- **Buses:** no route numbers in Version A (every bus is the right bus).
  - A bus that isn't signalled in time passes by.
  - A signalled bus pulls in, opens its doors for a limited time, then leaves.
  - Boarding means holding → at the kerb within a door.
- **Cars:** they keep a gap from the car in front and never overlap.

## Data recorded per session

- **Who and where:** tester number (P01, P02…, assigned when saved), source (remote / in-person), screening answer.
- **Outcome:** result, success, total time.
- **Behaviour:** buses passed, hand raises, hand raises away from the stop, time of first hand raise, sign opens, sign reading time, boarding door, bumps, number of bystanders.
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
- the single action button can hint at the answer;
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
