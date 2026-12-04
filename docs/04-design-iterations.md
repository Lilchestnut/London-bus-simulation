# 04 · Design iterations: bus guidance in Google Maps

**Goal:** guidance on *how to ride* (signal, tap once, request your stop), shown in the place first-time visitors already look: their navigation app. Maps already handles *which* bus well, so this isn't about navigation.

Each round uses a **different method or fidelity**, so the portfolio shows a broad range of methods (LO3, LO5). Every round must be **tested and changed by what testers did**.

## Rounds

| Round | Method | What it tests |
|---|---|---|
| 0 · Baseline | Coded simulation, Version A (numbered builds; see docs/versions.md) | How people cope today with no help: the research evidence |
| 1 · Divergent concepts | Paper or quick sketches | Three directions side by side (below). 3–5 quick tests, then pick one. |
| 2 · Structure | Clickable wireframes in Figma (grey boxes) | Flow, timing and wording. Ideally tested on a walk to a real stop. |
| 3 · Material exploration (optional, small) | A printed sticker or card on a bus stop post with a QR code into the app guidance | Can the real stop point people to the guidance? |
| 4 · Final | Polished, interactive Figma prototype; optionally built into the simulation as Version B | Comparison against the baseline |

## Round 1 concepts

- **A · In-app step card:** the bus leg of the route says "Raise your hand when the 8 arrives · Tap once · Press the bell before your stop".
- **B · Approaching-bus alert (lead concept):** a lock-screen or live alert, e.g. "Your 8 is 1 min away. Stand by the stop and raise your hand when you see it." It works with hands full and the phone in a pocket.
- **C · First-time guide:** a short "How London buses work" set of cards, offered the first time someone plans a bus route.

## How to test a wireframe

Wireframes are rough on purpose. Test whether people **understand and know what to do**, not how it looks.

- **Clickable test:**
  1. Link the screens in Figma's Prototype mode and open it on a phone.
  2. Give a task ("You're at the stop and your bus is coming. Use the phone to work out what to do.").
  3. Ask the tester to think aloud.
  4. Note hesitations, wrong taps, and "I don't get it" moments.
- **Comprehension check:** show a screen for about 5 seconds, hide it, then ask "What do you need to do when the bus arrives?"
- **On location:** walk to a real stop and watch the tester use it as a real bus comes.

Use 3–5 testers per round.

## Iteration log template (one per round)

- **What I made:** method, fidelity, screens.
- **What I tested:** task, number of testers, where.
- **What happened:** observations, quotes, numbers.
- **What surprised me:** unexpected discoveries (LO3).
- **What I changed and why:** link each change to a test result.

## Figma notes

- **Frames:** iPhone size (393 × 852), exported as PNG at 2×.
- **Map:** keep the map as a cropped image. Rebuild only the interface (search card, bottom panel, route row, buttons) as editable layers.
- **Possible plugin:** image.to.design can turn a screenshot into editable layers. Results vary; tracing by hand over a 40%-opacity screenshot is the reliable fallback.
- **Labelling:** label it a "recreation of the Google Maps interface for research purposes".
- **Route numbers:** if the phone says "take the 8", the simulation's Version B must bring back numbered buses (Version A deliberately has none).
