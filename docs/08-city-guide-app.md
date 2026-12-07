# 08 · City guide app: "Choose your city…"

> **Moved (7 Dec 2026):** this app is now its own project, `bus-rules-guide`, built locally first, with its own CLAUDE.md, brief, copy and city files. **Cities: London and Vancouver** (Brno dropped). The text below is the original brief, kept for the record.


## The idea

A travel app where a visitor **chooses the city they're going to** and learns **how to take the bus there**, step by step. It's the rules that change from city to city and that navigation apps don't explain.

**Where it came from:**
- **Louisa's original idea (late Oct 2026):** "an app travellers can download, select the city, and have all the information in one place." It grew out of her own confusion across Taiwan, Canada, the UK and the Czech Republic, and other travellers' stories.
- **Why the rules matter:** they really do differ between cities.
  - Tap on only vs tap on *and* off.
  - Pay per trip vs by time (e.g. London's 60-minute Hopper fare).
  - Wave at the stop or not.
  - Which door to board and leave by.
  - Press a button vs pull a cord (Canada) to stop.
- **The gap is real:** route planners (Google Maps, Citymapper, Moovit) cover *which* bus. Each operator explains its own rules, but only city by city. No single app was found that explains each city's riding rules in one place (desk check, Oct 2026).

## How it fits the project

- **In the design rounds** (`04-design-iterations.md`), this is **concept C, the "how buses work" guide**, built as a stand-alone app.
- **Round 1 compares it with:**
  - **A:** a step card inside Google Maps;
  - **B:** the approaching-bus alert.

  Testing shows *where* the guidance works best: a separate app before the trip, or inside the navigation app during it.
- **Keep it small** (the tutors' "too big a system" warning):
  - **3 cities**, chosen to contrast:
    - **London:** tap on only, wave at the stop, press the bell.
    - **Brno:** where tapping off was seen to be inconsistent.
    - **Vancouver:** the persona's home city, with a different stop signal.
  - **One journey per city:** the bus only.
  - The "every city in the world" version is a **future vision** slide, not something to build.
- **Accuracy:** check every rule against the operator's official website (TfL, DPMB Brno, TransLink), and keep the source link with each city's content. Don't publish rules from memory.

## Screen flow (draft)

1. **Choose your city** (mock-up v01 below).
2. **City overview:** a short "Taking the bus in ___" summary, plus the 4–6 key rules as icons.
3. **Step-by-step guide:** pay, at the stop, boarding, during the ride, getting off. One step per screen, with Louisa's illustrations.
4. **Quick card:** the rules on one screen, to glance at while waiting at the stop. This could become concept B later.

## Screen 1 · Choose your city (mock-up v01)

Mock-up file: `docs/mockups/city-guide-01-choose-city.png`

- **Look:**
  - Flat teal background `#A8D0CF`.
  - Dark red heading "Choose your city…" `#890D0F`, in a heavy, squared display typeface (confirm the exact font with Louisa).
  - A low-poly 3D red bus with grey smoke puffs and a soft shadow, at an isometric angle, facing front-left.
  - A white select bar with a dark red divider line and a dark red ▼ arrow. Placeholder "Select…" in pale pink `#DDC7C7`.
- **Animation:**
  1. Start with only the **empty teal background**.
  2. **The bus drives in** and stops in the middle of the screen, moving forward along its facing direction (towards the bottom-left), so it enters from the top right. Smoke puffs trail behind it.
  3. **A pause of a few seconds** with the bus at rest (around 1.5–2 s; tune by eye).
  4. **"Choose your city…" fades in**, then **the select bar** fades in just after.
- **The dropdown:** it lists the cities (London, Brno, Vancouver). Choosing one moves on to the city overview.

## Artwork needed from Louisa

- **The bus as its own PNG with a transparent background**, without the smoke and shadow.
- **The smoke puffs** as a separate PNG, or one per puff, so they can drift and fade while the bus moves.
- **The shadow** as a separate PNG, or it can be drawn in code as a soft shape.
- **The heading font name** (or the font file, if it's not on Google Fonts).
- Export at 2× the screen size, e.g. 1551 × 2172 like the mock-up.

## Build notes

- **Format:** a phone-sized web prototype (portrait, about 393 × 852 design frame), opened on a phone for testing.
- **Where it lives:** a separate folder in this repo (`city-guide/`), so it's hosted on the same GitHub Pages site: https://lilchestnut.github.io/London-bus-simulation/city-guide/
- **City content:** keep it in one data file per city (e.g. `city-guide/cities/london.json`). Then adding or correcting a city never means touching the screens.
- **Accessibility:** large text, high contrast, and the motion respects "reduce motion". The design is for visitors and non-native English speakers.
- **Testing log:** test it like the other concepts. Tasks such as "You've just landed in Vancouver. Find out how to get off the bus." Log results in `docs/rounds/`.
