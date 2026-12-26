# Hooters Wing It — Lore, Character Sheets & Game Building Reference Guide

> **Project:** Hooters Wing It  
> **Genre:** Single-Screen Retro Arcade Service Action (*Tapper*-Inspired)  
> **Camera Perspective:** Fixed Single-Screen Top-Down / Slight 3/4 Arcade Overhead  
> **Art Direction:** Authentic 16-bit retro arcade pixel art (SNES / 1983 Bally Midway *Tapper* homage) with vibrant Hooters orange (`#FF6B00`), warm amber bar wood, neon signs, and crisp pixel outlines  
> **Target Engine:** Playable HTML5 Pixel Prototype (`index.html`) → Godot 4.x Arcade Build  

---

## 1. Short Game Description & Core Lore

### Short Description
**Hooters Wing It** is a fast-paced, single-screen 16-bit pixel-art retro arcade game inspired by classic *Tapper*. Playing as **Sunny**, you sprint between **4 bustling wooden sports-bar lanes** on one fixed screen, pouring frosty draft beers at the taps and timing sizzling chicken wings in the **rear Wing Fryer** without letting them burn. Read each advancing fan's pixel order bubble (🍺 Beer, 🍗 Wings, or 🍺+🍗 Combo), slide the right order down the polished bar counter, catch returning empty mugs and wing baskets before they shatter off the edge, and dash down lanes for dropped tip bills to trigger a crowd-freezing **Game Day Hype Cheer**!

### The Lore of Hooters Wing It
It is **Championship Game Night** at the flagship retro Hooters arcade sports bar, and the biggest watch party of the decade has just blown the doors wide open. Three giant CRT sports TVs are blaring overtime plays, the neon sign is buzzing at full voltage, and hungry fans are flooding through all four entrance lanes at once.

To survive the shift and earn the **Golden Wing Trophy**, ace server **Sunny** teams up with veteran fryer chef **Chef Sizzle** and pep-squad mascot **Hootie the Owl**. Every lane demands razor-sharp rhythm: **Draft Beers** pour fast right at the bar taps, while **Signature Buffalo Wings** must be dropped into the twin rear fryers, timed to golden perfection, and rushed to the right lane before the basket burns or a hungry customer reaches the end of the counter. Survive escalating shifts — from **Happy Hour Warmup** to **Wing Wednesday** and **Overtime Game Day Rush** — and prove you can *Wing It* under pressure!

### Single-Screen Gameplay Layout
![Hooters Wing It Single-Screen Gameplay Mockup](Reference%20Images/Single_Screen_Gameplay_Mockup.jpg)

---

## 2. Main Characters & Pixel-Art Turnaround Sheets

### 1. Sunny *(Playable Server & Tap Master)*
![Sunny Pixel T-Pose Character Sheet](Reference%20Images/Sunny_T_Pose_Sheet.jpg)

- **Role & Personality:** Lightning-fast, upbeat flagship server who thrives during peak game-day chaos and never drops a mug.
- **Visual Design Notes:** Chunky 16-bit arcade proportions (~4 heads tall), dark brown high ponytail, crisp white sporty tank top with orange-and-gold owl emblem, bright Hooters orange athletic shorts (`#FF6B00`), orange-striped white crew socks, and classic white-and-orange sneakers.
- **Signature Action:** Instant vertical lane snap between all 4 bar taps, fast horizontal sprint down lanes for tips/empties, and one-button pivot to the rear Wing Fryer.

### 2. Chef Sizzle *(Wing Fryer Line Cook — NPC / Planned P2 Co-op)*
![Chef Sizzle Pixel T-Pose Character Sheet](Reference%20Images/Chef_Sizzle_T_Pose_Sheet.jpg)

- **Role & Personality:** Boisterous, proud wing perfectionist guarding the kitchen pass. Calls out *"HOT WINGS UP!"* when a fryer hits golden crispy and groans loudly if a basket burns.
- **Visual Design Notes:** Stocky retro arcade silhouette, thick dark handlebar mustache, bright orange bandana (`#FF6B00`), white cook shirt and butcher apron with orange/gold flame emblem, dark work trousers, black kitchen clogs.
- **Signature Action:** Tracks fryer timers, tosses fresh raw baskets during Rush Hour, and becomes playable **Player 2** in future local 2-player co-op (P2 manages fryers & sauces while P1 runs taps & lanes).

### 3. Hootie *(Sports-Bar Owl Mascot — Bonus Round Host)*
![Hootie Mascot Pixel T-Pose Character Sheet](Reference%20Images/Hootie_Mascot_T_Pose_Sheet.jpg)

- **Role & Personality:** High-energy owl mascot who blows his referee whistle to start each Shift, leads the crowd during **Tip Hype Cheers**, and hosts the classic *Tapper*-style **Halftime Shell Game Bonus Round**.
- **Visual Design Notes:** Plump golden-brown and cream owl feathers, big expressive pixel eyes, bright orange beak, orange athletic sweatband, black-and-white striped whistle lanyard, chunky orange sneakers.

### 4. Sports-Bar Customers *(4 Lane Archetypes)*
![Customer Archetypes Sprite Sheet](Reference%20Images/Customers_Sprite_Sheet.jpg)

1. **Jersey Regular *(Top-Left)*:** Blue `#12` jersey and cap. Orders **Draft Beer**; steady classic *Tapper* march pace.
2. **Foam-Finger Superfan *(Top-Right)*:** Red team shirt, shades, giant orange `#1` foam finger. Orders **Crispy Wings**; moves faster and frequently drops bonus tip bills.
3. **Biker Regular *(Bottom-Left)*:** Red bandana, beard, leather vest. Orders **Beer or Wings**; slides empty mugs and baskets back at high speed!
4. **Wing Champion *(Bottom-Right)*:** Checkered wing-eating bib and orange headband. Heavyweight tank who orders a **Beer + Wings Combo** — needs **both** items to satisfy and push all the way out!

---

## 3. Stations, Tools & Service Abilities

| Station / Action | Owner | Input (KB / Gamepad) | Primary Service Function | Risk / Arcade Counterplay |
| :--- | :--- | :--- | :--- | :--- |
| **Draft Beer Taps (×4)** | Sunny | `[Space]` / `[Z]` / `A` *(at tap, hands free)* | Rapidly pours a frosty draft mug and slides it leftward down the active bar lane. | Sliding a mug down an empty lane (or over-serving past the door) shatters the mug and costs a life! |
| **Twin Wing Fryers (×2)** | Sunny / Sizzle | `[E]` / `[X]` / `X` *(or move right + `[Space]`)* | **Tap 1:** Drops raw wings into an open fryer (3.0s sizzle). **Tap 2 (Green Ready Window):** Grabs a steaming **Hot Wing Basket**. | Leaving wings in past the 5.0s golden window **burns** them — must dump to trash (`[E]`), wasting precious seconds! |
| **Wing Basket Slide** | Sunny | `[Space]` / `[Z]` / `A` *(while carrying wings)* | Slides the hot checkered wing basket down the active lane to satisfy a Wing or Combo order. | Wrong-item hits still nudge a customer slightly but don't complete their order — match the bubble icon! |
| **Lane Sprint & Catch** | Sunny | `[← / →]` or `[A / D]` | Runs leftward down the counter aisle to catch incoming **empty mugs / baskets** mid-lane or scoop up **Tip Bills**. | Letting any returning empty mug/basket fly past the right tap shatters it and costs 1 life. |
| **Tip Hype Cheer** | Sunny + Hootie | Walk over glowing green `$` tip bill | Awards **+500 bonus points** and triggers a **3.0s Game Day Hype Cheer** that freezes all customers while you clear orders. | Risk-reward: dashing deep down a lane leaves the taps/fryer unguarded for a second! |

---

## 4. Game Mechanics Building Reference Guide

### Core Game Loop
```mermaid
flowchart LR
    A["Customers Enter 4 Lanes<br/>(Show Beer / Wings / Combo Bubble)"] --> B{"Check Order Icon"}
    B -->|Beer| C["Snap to Lane &<br/>Pour/Slide Draft Beer"]
    B -->|Wings| D["Drop Wings in Fryer<br/>(3s Cook -> 5s Ready)"]
    D --> E["Grab Crispy Basket &<br/>Slide Down Matching Lane"]
    C --> F["Customer Knocked Back<br/>& Slides Empty Return"]
    E --> F
    F --> G["Catch Empty Mug/Basket<br/>& Scoop Dropped Tips"]
    G --> H{"All Wave Customers<br/>Served?"}
    H -->|No| A
    H -->|Yes| I["Shift Clear Bonus<br/>& Escalate Next Shift"]
```

### Developer Mechanics Reference Table

| Mechanic | Short Description | Implementation Notes |
| :--- | :--- | :--- |
| **Single-Screen 4-Lane Grid** | Fixed `480×270` native pixel canvas scaled cleanly (integer nearest-neighbor). All 4 lanes, doors, taps, and twin fryers are always visible simultaneously. | Zero camera scrolling. Lane Y coordinates fixed at evenly spaced bars (`68, 120, 172, 224` in 270p space). |
| **Instant Lane Snap** | Pressing Up/Down immediately snaps Sunny vertically to the next lane's service point (classic *Tapper* feel). | Always snaps `player.x` back to the service aisle (`x = 388`) when changing lanes, matching original *Tapper* responsiveness. |
| **Order Matching System** | Each customer carries a visible order state: `BEER`, `WINGS`, or `COMBO` (needs both). | Matching item pushes customer far back (`-115px`), satisfies that requirement, awards `+150`/`+250` pts, and spawns an empty return sliding rightward. |
| **2-Basket Wing Fryer State Machine** | Each fryer cycles: `IDLE` → `COOKING (3.0s)` → `READY (5.0s)` → `BURNT`. | Visual progress bar above each fryer turns Yellow (`COOKING`), pulsing Bright Green (`READY`), Flashing Red (`LAST SECOND`), then Dark Smoke (`BURNT`). |
| **Empty Return Catching** | Served customers slide empty mugs/baskets back toward the right bar edge. | Touching an empty anywhere in its lane catches it cleanly (`+50 pts`). Passing `x > 382` shatters it and loses 1 life. |
| **Fail Conditions (Lives = 3)** | Lose 1 life if: (1) any customer reaches the right tap edge, (2) a full mug/basket slides off the left door wall un-caught, or (3) a returning empty shatters off the right edge. | Brief dramatic flash + round reset of active lane hazards; Game Over at 0 lives with instant arcade retry. |
| **Tip Pickup & Game Day Cheer** | Satisfied customers have a 25% chance to leave a green `$` tip bill on the counter. | Collecting grants `+500 pts`, plays crowd horn SFX, flashes neon signs, and freezes customer movement for `3.0s`. |
| **Shift Escalation** | Each cleared shift increases customer count, spawn cadence, and unlocks new orders. | **Shift 1:** Beers only. **Shift 2:** Beers + Wings. **Shift 3+:** Adds Combo Champions & faster empty returns. |
| **Bonus Round (Planned)** | After every 2nd Shift, Hootie hosts a *Tapper*-style **Halftime Shell Game**. | 6 frothy mugs or wing baskets appear; Hootie shakes 5 of them and shuffles — pick the 1 calm/golden prize for `+3,000 pts`! |

---

## 5. Controls Cheat Sheet & Project Map

### Controls Cheat Sheet

| Action | Keyboard (WASD) | Keyboard (Arrows) | Gamepad (Target) |
| :--- | :--- | :--- | :--- |
| **Snap Lane Up / Down** | `W` / `S` | `↑` / `↓` | D-Pad / Left Stick `Up/Down` |
| **Run Down Lane / Step to Fryer** | `A` / `D` | `←` / `→` | D-Pad / Left Stick `Left/Right` |
| **Serve Beer / Slide Carried Wings** | `Space` | `Z` | `A` / Cross |
| **Fryer Interact (Drop / Grab / Dump)** | `E` | `X` | `X` / Square |
| **Pause / Restart** | `P` / `R` | `P` / `R` | `Start` / `Select` |

### Project Folder Map (`C:\MakerStudio\07_Video_Games\Hooters Wing It\`)
- `index.html` — **Playable single-screen HTML5 pixel-art prototype** (open in any browser to play-test right now!)
- `LORE_AND_REFERENCE_GUIDE.md` — This Game Bible (auto-wired into **MakerStudio AI Hub → Overview**)
- `project_overview.json` — Structured MakerStudio AI Hub metadata
- `STATUS.md` — Active studio progress & next action
- `README.md` — Quick start & controls guide
- `Reference Images/` — Complete style-matched 16-bit pixel-art character turnaround sheets (`Sunny`, `Chef Sizzle`, `Hootie`, `Customers`) & `Single_Screen_Gameplay_Mockup.jpg`
- `assets/` & `src/` — Reserved for sprite atlases, chiptune audio, and future Godot 4 scene/script port
