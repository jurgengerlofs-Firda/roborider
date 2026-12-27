---
name: site-check
description: Check how the RoboRider site looks and works on laptop and iPhone (upright and sideways) - screenshots of every step, page errors, sideways scrolling, touch gestures on the 3D stage, broken internal links and the deployed version. Use for the weekly site check, after a deploy, or when asked whether the site or a change "looks right" or "works on mobile".
---

# RoboRider site check

One script walks the site the way a visitor does and reports what is wrong.

```bash
# the live site (needs roborider.nl on the environment's allowed hosts: use the "roborider" environment)
node .claude/skills/site-check/site-check.js https://roborider.nl <out-dir>

# the working copy
python3 -m http.server 8765 &
node .claude/skills/site-check/site-check.js http://localhost:8765 <out-dir>
```

While working on one page, `SITE_CHECK_ONLY=polish` in front of the command skips the long walk-through
(`=laptop`, `=iphone` and `=iphone-sideways` run only that walk-through; the four can run side by side)
of the 3D stage and runs only the polish and health checks (about twenty seconds instead of five minutes).
Run the whole thing before you report.

It writes screenshots to `<out-dir>` and prints one line per check (`OK` / `FAIL`), then `PROBLEMS: n`.

## What it covers

- **Formats:** laptop 1440x900, iPhone 14 upright, iPhone 14 sideways.
- **Pages and steps:** homepage top and 3D stage; rider preview with the live 3D stage; stage plot editor
  in 2D, the fly-in, 3D, an element selected, the settings panel and the palette; the free "watching in 3D"
  bar. Free and Pro both.
- **Touch (iPhone):** tap selects, one-finger drag moves gear, one finger looks around, pinch zooms, and a
  vertical swipe over the homepage stage still scrolls the page.
- **Less motion:** with "reduce motion" switched on (laptop and iPhone), the homepage scrolled to the end
  and the builder with the stage plot editor open: nothing loops or runs longer than a quarter second, and
  nothing that fades in on scroll stays hidden. To prove the check can fail, run once with
  `SITE_CHECK_MOTION=full`: the homepage lines should then say `FAIL`.
- **Polish:** every page links the shared stylesheet `roborider.css` and no longer defines the shared
  colours itself; the homepage works offline; on an iPhone the headline, the button and the sample link fit on
  the first screen in all five languages and the install tip (second visit) waits for the first scroll; 3D is
  listed in the Pro card and nothing spills out of the price cards; the homepage shows a real rider page and body text of at
  least 15px; the FAQ, the install tip and the builder windows use the shared timing and still work in a
  browser without it; a window closed right away is really gone; an empty rider shows an invitation that
  is not printed; Pro activation shows a tick once; a new row is marked; on a phone the builder has one clear first step, the preview page fits the screen and the
  whole stage plot stays in view next to the tray, upright and sideways; every guide has one picture or
  its own drawing.
- **Health:** page errors, sideways scrolling, every page in `sitemap.xml` loads, internal links resolve,
  and the service worker version that is deployed.

## How to judge the result

1. Read the `FAIL` lines first.
2. Then open the screenshots yourself. The script cannot see ugly: look for text that is cut off, things on
   top of each other, a stage that is cropped or mostly hidden, empty dark areas, buttons off screen.
3. Compare the deployed `sw.js` version with `sw.js` on `main`. A lower number on the live site means the
   last deploy has not gone out.

## What to do with findings

- Fix real problems on a branch and open a pull request. Never push to `main` and never merge: the owner
  approves.
- Run the script again on the working copy and include before/after screenshots in the report.
- Report in Dutch, shortest first: what is broken, what you fixed (with the PR link), what needs a decision.
- If everything passes, say so in two lines. Do not invent improvements to have something to report.

## Limits

This is iPhone-sized Chrome, not Safari on a real phone. Layout and gestures are reliable; smoothness, heat
and Safari-only quirks are not covered. The less-motion round sees CSS animations and
transitions, not the 3D stage, which draws its own frames. Pro is switched on locally with a test value, so real payments and
license checks are not exercised.

## Pictures of the example rider

The homepage and the guides show pictures of the example rider (`img/rider-sample.png`,
`img/guide-stageplot.png`, `img/guide-inputlist.png`, `img/guide-hospitality.png`). After a change to how
the rider preview looks, remake them from the working copy and check them by eye:

```bash
node .claude/skills/site-check/shots.js http://localhost:8765 img
```
