# Hooters Wing It — Mobile & Desktop Retro Arcade

A single-screen, **9:16 portrait mobile-first** 16-bit pixel-art retro arcade game inspired by classic **Tapper (1983)** — serving frosty draft beers and sizzling buffalo wing baskets down 4 bustling sports-bar lanes!

## Play on Your Phone (Installable PWA!)
1. Double-click **`Play_On_Phone.bat`** on your PC (make sure your phone and PC are on the same Wi-Fi).
2. Open the green `http://<YOUR-PC-IP>:8088/` link shown in the terminal on **Safari (iPhone)** or **Chrome (Android)**.
3. Tap **Share → Add to Home Screen** (iPhone) or **Install App** (Android) to launch **Hooters Wing It** full-screen with its **Hootie** app icon!

> You can also double-click **`index.html`** directly on your PC to play with mouse clicks or keyboard right away.

## Controls
- **Mobile Touch (Direct Tap!):**
  - **Tap any of the 4 Bar Lanes / Beer Taps** — Snap to that lane and pour/slide a Draft Beer (or slide carried Hot Wings!)
  - **Tap either Wing Fryer** *(or the bottom Orange/Green Fryer button)* — Drop raw wings, grab golden-crispy wings, or dump burnt wings
  - **Tap a returning Empty mug/basket or green `$` Tip** — Sprint down the lane to catch/collect & trigger **Hootie's Game Day Cheer**!
- **Desktop Keyboard:**
  - **`W / S` or `↑ / ↓`** — Snap between the 4 lanes
  - **`A / D` or `← / →`** — Sprint down a lane / step to fryer
  - **`Space` / `Z`** — Pour Beer / Slide Carried Wings
  - **`E` / `X`** — Fryer Action (Drop / Grab / Dump)
  - **`P`** — Pause | **`R`** — Restart

## Project Files
- `index.html` — 9:16 portrait mobile-first arcade game powered by your sliced Tripo pixel sprites
- `manifest.json` & `sw.js` — Progressive Web App (PWA) config & offline cache
- `Play_On_Phone.bat` & `serve_mobile.ps1` — One-click local Wi-Fi launcher for phone play-testing
- `assets/sprites/` — Transparent PNG pixel sprites sliced from your Tripo sheets (`Sunny`, `Chef Sizzle`, `Hootie`, and all 4 `Customers`)
- `assets/icon-192.png` & `assets/icon-512.png` — Home Screen app icons featuring Hootie
- `Reference Images/` — Full Tripo turnaround sheets & single-screen mockup
- `LORE_AND_REFERENCE_GUIDE.md` — Game Bible (auto-loaded in **MakerStudio AI Hub → Overview**)
- `project_overview.json` & `STATUS.md` — Hub metadata and studio status
