# Changelog

All notable changes to Niko's Cam are listed here, newest first. The GitHub Release
for each version uses its section of this file as the release notes.

## [Unreleased]

- Nothing yet

## [3.1.3] - 2026-12-04

New stamp layouts and a slimmer brightness control.

### Changed
- **Six new stamp layouts replace the old ones:** Film rebate, Data back, Contact slug, Hairline caption, Niko line and Monogram seal. They use the real app logo. The stamp ink is picked from the picture under it so it stays readable.
- **Everyone starts on the Niko line.** Phones that had an older stamp layout saved, or none, now show the Niko line. Pick another in Settings > Stamp. The old Style, Position and Bar colour rows are gone from the stamp settings.
- **Slimmer brightness control.** A narrow slider with one reset button (the plus and minus buttons are gone). The value tag sits beside the knob, away from the focus ring, and has more room at large font sizes. Settings > Advanced "Simple brightness control" switches back to the old curved slider.

### What to check
- Turn the stamp on. An upgraded phone should show the Niko line. Cycle all six layouts.
- Film rebate: the picture is fully visible between the strips, and the gallery Ultra HDR highlights match the plain JPEG.
- Very dark and very bright scenes: the stamp ink is readable on both. Try a long signature.
- Tap to focus near the left edge and near the right edge: the slider opens beside the ring, the tag stays on screen, and the knob drags.
- Largest font size: the value tag is not cut off.
- Reset button returns to 0. TalkBack reads Brighter, Darker and Back to normal.
- Take a Night photo and a panorama with the stamp on: the shot is saved either way.
- Seal ring text follows the circle with sensible letter spacing. Check the arrow symbol in Film rebate and the orientation of the Contact slug crop tick.

### Known issues
- At the largest font size the layout names "Hairline caption" and "Monogram seal" in Stamp settings may be cut off.
- Pixel drawing of the new layouts is checked by eye only; the gain map under the Film rebate can shift by up to about 2 px of photo, inside the edge feather.

## [3.1.2] - 2026-12-02

A simpler brightness graph: light dots.

### Changed
- **Light dots replace the boxed histogram.** A row of 24 small dots sits along the bottom edge of the picture. A bigger dot means more of the picture is at that brightness. Too much shadow or highlight is named on the picture ("Shadows 8%", "Highlights 12%"). Tap the dots to change the graph: Luma, then RGB, then Off. The drawer Histogram option still does the same, and brings the dots back after Off.
- **The look name pill is gone from the picture.** Open the look from the Look word on the line under the picture, from the drawer, or by swiping up.
- **Pro shows the Luma dots** at the bottom edge too (hidden while the Pro rail is open).
- The lens row sits 40 dp higher so it never covers the dots.

### What to check
- Photo: 24 dots along the bottom edge. Point at a bright sky and see "Highlights n%"; cover the lens and see "Shadows n%".
- Tap the dots: Luma, RGB or Off shows for about a second and a half. The drawer Histogram option changes the same way and brings them back after Off.
- Pro: Luma dots by default; tap once for RGB, again for Off; the drawer option restores them.
- The lens row sits clear above the dots; tapping a stop never changes the graph; tap-to-focus works above the dots strip; shutter and flip are unaffected.
- The look name pill is gone and the look still opens from the three places above. At the largest text size the labels stay readable.

### Known issues
- The bottom 48 dp strip of the picture belongs to the dots: tap-to-focus does not work there, and a double-tap there cycles the graph twice instead of flipping the camera.
- After the dots go Off, the way back is the drawer Histogram option.
- At the largest text size the "Shadows" or "Highlights" word can crowd the centre mode word.

## [3.1.1] - 2026-12-02

Quick fixes to the new interface, from using it on the phone.

### Changed
- **Photo mode shows what Photo needs.** The line under the picture now shows your Look and HDR (one tap each: Look opens the looks panel, HDR switches On/Off). Shutter speed, ISO, aperture and EV are only in Pro now. In Night it shows the Look and the night length (3 s, 6 s, Deep). Pro and Video are unchanged. To change brightness in Photo, tap the picture and drag the brightness control as before.
- **Mode words sit together.** Night, Photo and Video are now a compact row around the centre instead of spread across the screen; the other modes scroll in as you swipe. Tap a word or swipe to change mode.
- **A slimmer lens row.** The 0.5 / 1x / 2 / 5 row is thinner and shrinks to a small "1x" chip after 3 seconds; tap the chip, pinch or change zoom to bring it back. The stops are still easy to hit. The brightness graph (histogram) moved to the top-left, so the lens row no longer covers it.
- Behind the scenes: CI is faster and cancels superseded runs, and there are new runbook and architecture docs (no change to the app).

### What to check
- Photo and Night: the line shows Look and HDR (or Night length), tapping them works, the lens row is slim, and the app opens without a crash.
- Wait 3 seconds: the lens row becomes a chip; tapping the chip, pinching or changing zoom brings it back; tapping a stop still zooms on both cameras.
- Mode words: Night, Photo and Video sit close together; swipe and tap change the mode; at the largest text size the words do not overlap.
- Turn on the histogram in the drawer: it sits top-left under the look name and the lens row does not cover it. In Pro it must not cover the white-balance readout.
- Pro and Video still show all their numbers and rails. TalkBack reads the Look and HDR controls.

### Known issues
- In Photo, zoom between the lens stops needs a pinch; the number rail is in Pro and Video only.
- With TalkBack, the lens row can fold into its chip while you explore; double-tap the chip to open it again.
- In Pro, the histogram may sit close to the top-left readouts.
- The look name shows twice in Photo (top-left pill and the line); say if you want one removed.

## [3.1.0] - 2026-12-02

The first stable 3.1: a new interface, a real gallery, calmer Pro tools, faster and truer photos.

### Added
- **The new interface ("Rangefinder"), on by default.** The picture, one line of live numbers (zoom, shutter, aperture, ISO, exposure) that are also the controls, the shutter, the thumbnail and the mode words. Tap a number for an instrument rail with a value bubble, detent clicks and - / + ends. Swipe the picture down for the control drawer (settings, ratio, RAW, flash, HDR, timer, grid, histogram, tone, shooting tools), swipe up for the looks panel. In Pro the rail stays open and the big card is gone. The lens row (0.5 / 1x / 2 / 5) shows in Photo, Deep Night, Pro and Video. Settings is a calmer spec sheet with Photo intelligence inside Advanced. One look everywhere: the design system, type and motion are shared by the camera, Settings, the gallery and the viewer. Turn it off in Settings > Advanced > Rangefinder interface to get the previous interface back. If it ever fails to start twice in a row it turns itself off and tells you once.
- **Gallery.** Open it from the grid icon in the photo viewer: every Niko's Cam photo in Pictures/Niko's Cam in a 3-column grid with date headers, a fast date scroll, select, share, and delete with a 6-second Undo. A photo that is still finishing shows its ring and cannot be edited, shared or deleted yet.
- **Photo access, asked only when you open the gallery** (never at startup). Without it Android only shows photos the app saved itself, which is why only one picture used to show. "Not now" is remembered; a calm screen offers the system picker. With "Selected photos only" on Android 14 or later a line explains and a button opens Settings.
- The photo viewer shows "n / m", swipes through every photo, swipes down to go back, and has an info card with exposure, ISO, aperture, size and date. Edit is a filled yellow pill.
- **Pro panels close on a tap.** In Pro, tapping the picture or empty space closes the open panel (it only closes, focus does not move); the shutter still takes the photo with a panel open.
- **Smart processing indicator**, live look swatches and a much shorter, clearer problem report with `final-view` (carried from the 3.1 betas).

### Changed
- **Faster photo finishing**, looks that keep the exposure you saw, calmer colour under a look, and a highlight guard so bright patches of light stay smooth (carried from betas 7 to 10).

### What to check
- First launch: the new screen opens, the picture shows, and the shutter, flip and thumbnail work. Force-close it and reopen: still the new interface.
- Tap the picture to focus, then drag the brightness sun up and down: the drawer and the looks panel must not open. Pinch to zoom, double-tap to flip, swipe sideways to change mode, swipe down for the drawer, swipe up for looks, tap outside a panel (it should only close).
- Take photos back to back, with the volume key, with a 3-second timer, in Deep Night, and in Pro with manual shutter and ISO: each saves and the thumbnail updates.
- Record a video; try time-lapse and panorama.
- Use the drawer for flash (Off, Auto, On, Torch), timer, grid, RAW, ratio, HDR, tone, histogram and shooting tools.
- Open Settings, scroll every row, flip Advanced > Rangefinder interface off and on, open About and Stamp.
- Open the gallery (permission question the first time), select, delete and Undo; a photo still finishing shows its ring.
- Large text and TalkBack: labels are read, the controls are at least 48dp, and the rail and drawer scroll on short screens.
- Photos, brightness and HDR look like beta.10.

### Known issues
- This is the first time the new interface is used on a phone; the screens are checked by tests, not by hand yet. If anything is wrong, send the problem report.
- If the new interface crashes after it has been showing for a couple of seconds, it does not turn itself off; clear the app data or tell me.
- With "Selected photos only", the gallery shows just the photos you allowed.
- The Settings detail pages (Stamp, Dark-scene guard, Sensor health, About, This phone) keep their older layout inside the new sheet, with larger text.
- Photos cannot show badges (Burst HDR, Deep Night...) in the gallery yet, and there is no Before/After.
- Very dark looks (The Late Scene) on dim scenes are lifted by at most 0.75 stop on purpose.
- The Pro tool panel now closes on a tap outside it, with no Settings switch.

## [3.1.0-beta.10] - 2026-12-02

Faster photo finishing, looks that no longer darken your photos, and calmer colour.

### Changed
- **Photo finishing is faster.** Frames are decoded in parallel and the heavy pixel steps now use all the cores. The picture is the same, it just arrives sooner. It falls back to one thread when the phone is hot or short on memory.
- **Looks keep the exposure you saw.** After a look is applied, the photo's brightness is held close to what it was before the look (a small budget for moody looks), and shadows can no longer be crushed to pure black as badly. Highlights, colour and the HDR boost are not touched.
- **Colour no longer stacks.** The viewfinder colour match used to add saturation on top of the look. Under a look it now only calms colour, never adds, so selfies and greens look less over-vivid.
- The problem report now shows `final-view`, how much brighter or darker the saved photo is than the viewfinder after the look, and the look guard's numbers.

### Added
- **Highlight safe finish** (Settings > Advanced, off by default). When on, the final brightness match never darkens bright areas and local contrast fades out in highlights, so a bright patch of light stays brighter in the middle than at its edge.
- The problem report records, per shot, what each processing step did (brightness, clipped share, whether a bright patch's centre is darker than its edge) and a log-only guess of the scene type (lamp, backlit, low light...). They change nothing in your photo.

### What to check
- Take a normal photo and a night photo; the shot-to-saved time and the stage times in the report should be clearly shorter than in beta.9.
- Take 6 to 8 shots back to back: the phone should not get hot or stutter and every shot should save.
- Use The Big Screen, The Last Light and The Late Scene on a normal scene and compare the saved photo with the viewfinder (see `final-view` in the report): it should be close, not much darker.
- Take a selfie with and without a look: colour should be calmer, skin not orange, nothing dull or grey.
- Shoot a lamp lighting a wall with Highlight guard on, then with Highlight safe finish off and on: the bright pool should be smooth.
- Shoot in a dark room: shadows clean, not lifted into grey or noisy.
- Take one Deep Night shot and check it saves; open an Ultra HDR photo in your gallery and check the highlights are not glaring.

### Known issues
- Very dark looks (The Late Scene) on dim scenes are lifted by at most 0.75 stop, so some stay moody on purpose.
- A very dark result that was already dark before the look (for example a lamp against a black background) is not lifted; this needs a decision.
- Under a look, colour is no longer boosted to match the viewfinder; selfies may look a little calmer.
- On a phone that is already hot, finishing may stay slower because it falls back to one thread.
- Highlight safe finish is off by default; whether it should be on is for you to judge.
- Photo finishing times and the new looks' numbers are from tests; not yet judged on a phone.
- Gallery grid, wider access to your Niko's Cam photos and the calmer interface are designed but not built yet.

## [3.1.0-beta.9] - 2026-12-02

Bright patches of light (a lamp on a wall, a window, a lit ceiling) now stay smooth and detailed instead of turning into a flat grey disc.

### Added
- **Highlight guard** (Settings > Advanced > Highlight guard, on by default). When a bracketed photo is blended, the normal exposure now stays in charge wherever it is usable. The darker frame takes over only where the normal one is close to clipping, and the brighter frame stops adding glare to bright patches. The blend uses smooth transitions, so the blocky edge around bright patches should be gone. Turn it off to get the previous look and compare.
- The problem report records whether the guard was on and how much the dark frame led.

### What to check
- Lamp on a wall (the shot that showed a flat grey disc): the bright pool should be smooth with plaster texture, no flat darker disc and no blocky edge. Compare with the stock camera.
- Bright sky with clouds: cloud detail is still there, the sky is not glaring or blown out compared with the viewfinder.
- Dim indoor room: as bright as the viewfinder, shadows lifted and clean, no new grain.
- A face, indoors and in daylight: skin tone and colour match the viewfinder, no blotches.
- Dark edges next to bright areas: no halos or fringes, and no flicker between two shots of the same scene.
- Time from shutter to saved feels about the same as beta.8. Settings > Advanced > Highlight guard off brings back the old look.

### Known issues
- Highlight guard is on by default and changes how every bracketed photo is blended; turn it off in Settings > Advanced to compare.
- Strongly coloured highlights (neon, a red sunset) where one colour clips while the picture is not yet near white may look slightly more clipped than before. This matches the stock camera.
- The guard has not been judged on a phone yet; the lamp-wall result is from tests and the new log.
- The problem report can say "guard on" for a shot where no blending ran.
- Photo processing still takes about 6 to 8 seconds per bracketed shot.

## [3.1.0-beta.8] - 2026-12-01

A processing indicator you can actually see, Deep Night covered, and a much easier problem report.

### Added
- **Problem report that survives a paste.** "Report a problem" and "Share the log" now give a short summary first: one settings line, then the last 6 shots with each frame's exposure and ISO, brightness and clipped highlights in the viewfinder versus the result, the tone and merge path, and timings. The long raw log is still there under "Share the full log".
- Deep Night shots now show the processing indicator and the pill ("Stacking night frames" and so on).

### Changed
- **Processing indicator timing.** The ring and the developing thumbnail now follow how long photos really take (under a second) instead of a slow fixed timer, so you see the blades fill. When a photo is ready they fill to full, flash green, and the thumbnail gives one small pulse. The indicator stays visible for at least 0.7 s, and never delays the shutter or your next shot. If you open a photo just after it finishes, the pill shows "Ready" once.

### What to check
- Take a normal photo, then a Deep Night photo, with Smart processing indicator on: the thumbnail develops, the blades fill, and "Ready" shows once, not twice.
- Take a Deep Night shot, then another right after: the busy notification goes away when both are done.
- Turn Smart processing indicator off and take a Deep Night shot: no pill and nothing changes from before.
- Settings > Report a problem (or Share the log): the share sheet offers a file and text, and the text opens with one settings line and a short block per recent shot. "Share the full log" still gives the long file.
- Photos look the same as beta.7 in brightness and the shutter feels no slower. In the report, compare "view hi" with "result hi" and the ms timings.
- Optional, to help us: shoot a bright lamp on a wall with HDR on and off, wait a few seconds, then share the log.

### Known issues
- Some report fields (clipped share, timings, skipped samples) fill in a moment after the photo is saved, so share the log a few seconds after the shot.
- A Deep Night shot that fails to save may flash "Ready" for a moment.
- Older app versions cannot read the new log lines.
- The indicator's fill speed is learned per session and starts from defaults after each restart.
- Burst HDR can turn a bright lamp pool on a wall into a flat grey disc with a mosaic edge. Still being investigated; the new report records what we need to fix it.
- Not yet judged on a phone: animation timing.

## [3.1.0-beta.7] - 2026-12-01

A calmer, livelier look panel, swatches that follow the camera, and a processing indicator that says what your shot is going through.

### Added
- **Live look swatches.** While the look panel is open the swatches follow the camera (a few times a second) so you see each look on what you are pointing at. They stop when the panel closes, when you press the shutter or record, when the phone is hot, and when animations are off (one still frame). Turn off in Settings > Advanced > Live look swatches.
- **Smart processing indicator** (new interface). While a photo is finishing, its thumbnail develops from soft grey into colour with a shine, and an eight-blade ring fills round it; when it lands the blades flash green and the thumbnail gives one small pulse. Open the photo while it is still finishing and a slim pill under the top bar, with the Niko's Cam mark, says what is happening (Finishing your photo, Stacking night frames, Merging exposures, Developing RAW, Applying a look, Sharpening your zoom), then "Ready". Turn off in Settings > Advanced > Smart processing indicator to get the thin yellow ring and no pill.
- The copyright line (Copyright 2026 Nikezverapps) in the LICENSE file and on the Credits page.

### Changed
- **Look panel header:** the look name is now larger and easier to read (sentence case, scrolls on one line), with a two-line vibe text under it, and the name and vibe cross-fade when you change look.
- **Look panel motion:** the panel slides and fades in and out, arrows fade, the selected swatch grows smoothly and its tick scales in, and Adjust and the swatches cross-fade. With animations off everything snaps. The shutter is never delayed.

### What to check
- Open the Look chip: the swatches follow the camera gently with no stutter in the viewfinder. Close it and they stop.
- Press the shutter with the panel open: the shot is taken at once and the panel closes.
- Start a video with the panel open, and once with a warm phone: the swatches freeze, the viewfinder stays smooth.
- Take a night shot and a bright-scene shot: the thumbnail develops with the eight-blade ring, then flashes green once. Open the photo while it is still finishing: the pill says what is happening, then "Ready".
- Take two quick shots in a row: nothing sticks and the ring ends up idle.
- Turn on "Remove animations" in system settings: the panel and pill snap, and the swatches stay still.
- Turn off Live look swatches, then Smart processing indicator: you get one still frame and the thin yellow ring with no pill. Switch to the classic interface and confirm it looks as before.
- At the largest text size the look name and the pill text do not clip.

### Known issues
- The processing words and the ring are time-based estimates, not real progress, so a stage word can appear a little early or late.
- With several quick shots only the newest one shows its status; the older photo's pill ends when the queue is empty.
- A photo that failed to process still shows "Ready", because the camera's own picture is kept.
- RAW + JPEG merges show only generic words.
- The tray and mode bar briefly overlap the look panel while it closes (about 0.2 s).
- Not yet judged on a phone: animation timing and the pill's position against the editor hint.

## [3.1.0-beta.6] - 2026-12-01

Credits and licences: everything borrowed is listed in the app, with its licence.

### Added
- **Credits and licences** page (Settings > About > Credits and licences). It lists what is ours, the libraries the app uses, both fonts, the GeoNames place data and the ML Kit models, each with its licence, and shows the full licence texts inside the app.
- `THIRD_PARTY_NOTICES.md` in this repository: the same attribution list in plain text. It is an attribution list, not legal advice.

### What to check
- Settings > About > Credits and licences opens, Back returns to About, and Back again closes settings. Try it in the classic and the new interface.
- Tap each licence title: the text shows and scrolls inside its box without fighting the page scroll.
- At the largest text size nothing is cut off and every row is still tappable.
- Read the "Made by us" lines: the icon and logo line and "developer photo source not confirmed yet" should match what you meant.

### Known issues
- The developer photo's source is marked "not confirmed" until the owner confirms it.
- Screen readers read the expand arrow on licence rows aloud and the row doesn't announce expanded or collapsed yet.
- Verified by tests only, not yet on a phone.

## [3.1.0-beta.5] - 2026-12-01

A cleaner look panel and a thinner brightness control, both with On/Off switches in Settings > Advanced.

### Added
- **Look panel** (new interface, tall phones). The picture stays clean: nothing sits on it until you tap the Look chip. The chip opens a curved panel under the picture with the look's name and a one-line vibe, Colour / Slide / Cinema / B&W tabs and round swatches. Arrows appear on the picture's edges only while the panel is open. Swipe the Look chip left or right to change look; a small name toast shows. Taking a photo closes the panel, and the shutter row moves down while it is open.
- **Adjust** inside the panel: Strength with big - and + buttons, Contrast, and the other look sliders by scrolling, plus a Back to original button.

### Changed
- **Brightness control is thinner.** A hairline track with tick marks and a yellow centre tick, a ring knob with a value tag, ring + and - buttons, and a round undo button (Back to normal) that dims when brightness is already normal.
- The beta.4 look strip and its always-on arrows are gone.

### What to check
- Tap the Look chip: the panel rises and the shutter row moves down. Take a photo: one photo, the panel closes, and the photo has the look you saw.
- With the panel open, try Back, a tap on the picture, Close and a mode swipe: each closes it and the shutter row returns.
- Swipe the Look chip left and right: it steps through looks and shows a toast without scrolling the chip row. A plain tap still opens the panel.
- Tap the arrows on the picture. Tap to focus and pinch to zoom still work elsewhere on the picture.
- Adjust: change Strength and Contrast, press Back to original, and confirm brightness is unchanged.
- Tap the picture for brightness: the + / - rings, the knob and the undo ring all agree, and undo is dimmed at 0. Try 1:1 and 16:9 so nothing is cut off.
- Start a video, or open Quick settings, with the panel open: it closes.
- Short screen or the largest text size: the old look dock appears instead.

### Known issues
- Swatches are one snapshot of the scene, not live.
- Imported LUT looks can't be picked while Look strip is on. Turn it off in Settings > Advanced to use them.
- Opening settings with the panel open can leave it open behind settings; Back closes the panel first.
- A look exposure set in the classic Tone dock isn't reset by Back to original.
- On a 1:1 or very short picture the brightness column can run close to the lens row.
- Beta; verified by tests only, not yet on a phone.

## [3.1.0-beta.4] - 2026-12-01

A simpler brightness control and a friendlier look picker, both with On/Off switches in Settings > Advanced.

### Added
- **Simple brightness control.** Tap the picture and a panel appears beside the focus ring with big Brighter and Darker buttons, a sun you can drag, words like "Brighter +1", and a Back to normal button. It stays until you press the shutter, change mode or leave it for 10 seconds.
- **Look strip** (new interface, tall phones). Look swatches sit on the picture; big arrows and a swipe on the strip change the look and show its name for a moment. "All looks" opens a panel with the look's name, a one-line vibe, Strength - and +, a Back to original button, and tabs for Colour, Slide, Cinema and B&W.

### What to check
- Tap the picture: the brightness panel opens beside the focus ring. Try it low on the screen and near the look strip.
- Take a photo with the panel open: it closes and the shot matches the preview.
- Swipe the strip and tap the arrows: the name shows for about 2 seconds, and it wraps from the last look to the first.
- "All looks" opens above the shutter, the shutter still works, and a tap on the picture closes it.
- Strength - and +, and Back to original, change the preview as expected.
- Start a video: the strip and arrows disappear and the look stays.
- Switch both options off in Settings > Advanced: the old slider and look tray come back.
- Set the text size to the largest: nothing is cut off.

### Known issues
- Imported LUT looks can't be picked while Look strip is on. Turn it off in Settings > Advanced to use them.
- Look swatches use one snapshot of the scene, not a live view.
- The plain look is shown as Original, and the old Studio Original is now Studio Original.
- Near the left or right edge of the screen the brightness panel can sit under the look arrows.
- Beta; verified by tests only, not yet on a phone.

## [3.1.0-beta.3] - 2026-12-01

Quick fixes for two problems found on 3.1.0-beta.2.

### Fixed
- The gallery thumbnail now shows your latest photo as soon as the app opens, not only after you take a new one.
- The viewfinder no longer goes dark (looking like a negative) when you come back from viewing a photo with a filter on.

### What to check
- Open the app: the thumbnail shows your latest photo.
- Pick a look with a vignette (Cyberpunk, Deep Shadow, The Old Reel), shoot, open the photo, then come back: the viewfinder looks normal with the filter still on.
- Repeat with the Looks engine (beta) on and off.

### Known issues
- Verified by tests only, not yet on a phone.

## [3.1.0-beta.2] - 2026-12-01

Our own look names, a look guide you can long-press, a new Dream Veil look and smaller look names that scroll when they are long.

### Added
- **Own look names.** 16 looks now carry our own names: The Old Reel, The Warm Memory, The Bold Palette, The Electric Bloom, The Honey Hour, The Night Shift, The Quiet Pastel, The Big Screen, The Late Scene, The Rainy Window, The Summer Epic, The Last Light, The Snapshot Days, Matte, Golden Hour and Bright. Saved looks still load under the new names.
- **Look guide.** Long-press a look tile to see its name, a one-line vibe and what it is best for.
- **Dream Veil.** A new look with a soft glowing diffusion around highlights. It shows only while the Looks engine (beta) switch is on. Photos and the live viewfinder glow; video gets only the soft tone.

### Changed
- Look names are smaller. A name too long for its space scrolls sideways in the picker, the top pill and the yellow look button. With animations off it stays still and ends in "...".

### What to check
- Long-press a few look tiles: name, vibe line and "Best for" appear.
- Long names scroll, short names stay still; with animations off they stay still with "...".
- Saved looks (the ones renamed above) still load under their new names.
- Engine on: Dream Veil on a portrait and a night scene with lamps. Soft glow around highlights, black stays black, viewfinder matches the saved photo.
- Engine off: Dream Veil is hidden and everything is as before.

### Known issues
- Dream Veil in video is tone only (no glow).
- The viewfinder glow approximates the photo glow.
- Look names are 10.5 sp, smaller than the app's usual 12 sp minimum, as requested.
- Beta; verified by tests only, not yet on a phone.

## [3.1.0-beta.1] - 2026-11-30

First build of the 3.1 line: a new look engine you can try, switched off by default. With the switch off nothing is different from beta.8.

### Added
- **Looks engine (beta)** in Settings > Advanced. Off keeps the classic looks. On uses the new look maths:
  - Contrast, highlights and shadows curves that keep black black and white white, with no clipping and no milky blacks.
  - Warmth and tint work on real colour temperature, so white stays white.
  - Imported colour lookup (LUT) looks are handled in the right colour space and rounded properly.
  - Twelve retuned core looks: Original, Portrait, Crisp, Vivid, Mono, Faded, Sunset, Soft, Cyberpunk, Deep Shadow, the warm film-style look and Teal & Orange (names unchanged for now; new names come next).
  - Newly picked looks start at strength 0.8.
  - The live viewfinder runs the same recipe as the saved photo (Android 13 and newer; older phones and imported LUT looks keep the older preview).

### Fixed
- Switching the engine back to classic returns a look that was at 0.8 to full strength.

### What to check
- Turn the engine on and pick Original, Crisp and Deep Shadow on a scene with bright cloud and a deep shadow: cloud texture stays, black stays black.
- Compare the viewfinder with the saved photo; they should match. Try Cyberpunk at night.
- Move Warmth, Tint, Contrast and Highlights: no colour cast on white, no clipped sky.
- Try an imported LUT look and a video with a filter, with the engine on and off.
- Turn the engine off and confirm photos look the same as before.

### Known issues
- The other 33 looks keep their old recipes; with the engine on they run through the new maths, so heavy looks like Noir look softer.
- Look names are unchanged for now.
- Beta; verified by tests only, not yet on a phone.

## [3.0.0-beta.8] - 2026-11-29

Layout and filter changes. The new interface gets a layout built for tall phones; the classic screen is unchanged apart from the reset-on-open setting.

### Changed
- Lens row on the bottom edge of the picture (new interface): tap a stop (0.5, 1x, 2x, 5x, 10x, whatever your phone has), long-press for the zoom dial, pinch still works. The lit stop shows the live zoom.
- The yellow dot now sits right under the selected mode label.
- New layout for tall phones: the gear stays above the picture, then the chips (about 73% down), the shutter (about 82%) with the thumbnail and flip button beside it, and the modes (about 90%). Phones shorter than about 1.9:1 keep the old arrangement.
- The viewfinder shows which filter is on: a small pill at the top of the picture (the look name, plus "· Tone" when a tone slider is moved) and the look button turns yellow.
- Filters now reset every time the app is opened. The setting is renamed "Keep my look between launches" and is switched off once for everyone; you can switch it back on.

### Fixed
- Ultra HDR photos taken with the flash get only a slight extra pop (about 7%) instead of glaring highlights.
- The stamp says Ultra HDR only when the saved file really has the HDR layer.
- The capture record now says whether the flash fired.

### What to check
- Tap each lens stop, long-press the row, pinch.
- The dot sits tight under the mode label; scrub the mode bar.
- One-handed reach to the shutter on the tall phone; chips above the shutter, modes below, gear above the picture.
- Close and reopen the app: a filter you set is gone. Pick a look: the pill and the yellow look button show its name. Move a tone slider: the pill adds "Tone".
- A flash shot of a glossy poster in the dark keeps its detail; a daylight Ultra HDR shot looks as in beta.6.

### Known issues
- The picture starts at the status bar plus 40 dp; the exact height depends on your phone, tell me if it is not about 90 dp. The gap between picture and chips is 17 to 22 dp, and the modes land at about 90%.
- On a 360 x 800 phone the shutter is about 84% and the modes about 94%.
- In the rare case the encoder finds no bright highlights and saves a plain JPEG, the stamp can still say Ultra HDR.
- Beta; verified by tests only, not yet on a phone.

## [3.0.0-beta.7] - 2026-11-28

Polish for the new interface (turn it on with the "New interface" switch at the top of Settings). The classic screen is unchanged. No photo, HDR or flash changes in this build.

### Changed
- One zoom pill on the bottom edge of the picture (tap = next zoom stop, long press = the zoom dial). It replaces the old zoom chip row, and the video status strip and the format line that were drawn twice are gone.
- A thin yellow ring around the gallery thumbnail while photos are still processing (it holds still if your phone has animations off).
- Double-tap the picture to flip between the front and back camera. It does nothing while recording or while a shot is being taken.
- Plain one-line messages with one action: "The camera isn't available" (Try again) and "Storage is full" (Open storage settings).

### What to check
- Tap the zoom pill through the stops, and long-press it.
- Take a photo: the ring shows on the thumbnail and goes away when the photo is ready.
- Double-tap to flip the camera; try it while recording (it should not flip).
- Tap to focus still works.

### Known issues
- A single tap now waits about 0.3 s (the double-tap window) before it focuses in the new interface. Tell me if that feels slow.
- The storage message appears when a save fails for lack of space, not as an early low-space warning.
- Beta; verified by tests only, not yet on a phone.

## [3.0.0-beta.6] - 2026-11-27

### Fixed
- Ultra HDR photos were far too bright in Google Photos (other galleries looked normal). The camera's full HDR boost was being reused on the finished photo. The boost is now capped at 1.5 stops and scaled by a new HDR strength setting.
- Framed photos no longer glow around the edge of the picture in HDR viewers: the HDR layer now fades out over the picture's outer edge.

### Added
- HDR strength row in the quick sheet's Pro tab: Soft, Natural (default, about one stop) and Full (the cap). Your choice is remembered.
- Ultra HDR on/off chip on the camera screen (sun icon, next to the Burst HDR chip). It shows on phones 400 dp wide or more, and not in video or Night; the quick sheet's Pro tab always has the switch.

### What to check
- A bright-wall selfie and a window shot in Google Photos next to the stock camera: highlights bright but not glaring, skin and mid-tones like the normal JPEG.
- Try Soft, Natural and Full on the same scene.
- A photo with a frame or border: no glow around the picture.
- RAW+JPEG: the JPEG looks like the others. Some galleries hide the DNG file, which is normal.

### Known issues
- Beta; the brightness is verified by tests only, not yet on a phone. If it is still too bright in Google Photos, send the photo and a Diagnostics report.

## [3.0.0-beta.5] - 2026-11-27

### Fixed
- Burst HDR no longer comes out dark with a blown-out sky. It used to shoot four frames about 1.1 stops under and brighten them with a curve. It now shoots a dark frame (keeps the clouds), two normal frames and a bright frame (lifts the shadows), fuses them, and holds the result to the viewfinder's brightness.
- The dark frame goes deeper with the Burst HDR strength (1.2 to 2 stops under), so cloud detail survives in bright skies.

### What to check
- A cloudy sky from a window or rooftop: clouds keep their shape and the buildings are not black. Compare with your usual camera from the same spot.
- A dim room: the Burst HDR shot is about as bright as the viewfinder. The saved photo's record should show a parity value near 0.

### Known issues
- Beta; verified by tests only, not yet on a phone. Settings > Advanced > Comparison tests > the exposure-match switch turns the old four-dark-frames merge back on.

## [3.0.0-beta.4] - 2026-11-26

### Fixed
- Zebra stripes and the histogram now use the same brightness weights as the photo pipeline, so what they show matches the saved photo.
- Focus peaking no longer lights up on sensor noise at high ISO.
- Noise reduction and sharpening ramp smoothly with the real ISO (boost included) instead of jumping at ISO 800.
- Panorama stamps now carry the date and, when location is on, the place.
- The Settings stamp preview shows the DEEP NIGHT box as an example.

### What to check
- Zebra on a bright green object matches how bright it is in the saved photo.
- Peaking stays calm in a dark room.
- A panorama stamp shows the date.

### Known issues
- Beta; these changes are verified by tests only, not yet on a phone.

## [3.0.0-beta.3] - 2026-11-25

### Fixed
- Daylight photos are no longer handed to the Deep Night engine. Photo mode now hands off only in genuinely dark light (very high ISO and a long exposure).
- The DEEP NIGHT box in the stamp appears only on photos shot in the Night section.
- Multi-frame photos keep the viewfinder's brightness (the result is held to within about a third of a stop of the preview), and the exposure-drift log now reads the right frame.
- The stamp logo is the real app icon again, not a redrawn copy.

### Added
- Video ratio: video has the same ratio choices as photo (in the quick sheet, General tab). When the camera has no native size for a ratio, the clip is recorded at the normal size and cropped afterwards; the full-frame original is kept if the crop fails.
- Mode-bar scrub: the highlight follows your finger across the modes, with a light tick per mode, and settles on release. It works on the classic and the new bar, and on swiping the picture.

### Known issues
- Beta. The video crop's rotation and the scrub feel are unverified on a phone: please try a portrait 1:1 clip, a landscape 4:3 clip, and scrubbing both bars.

## [3.0.0-beta.2] - 2026-11-25

Second beta of the 3.0 line: more consistent photos, a new Settings page, a safety net for shots, and the first stage of the new interface (opt-in).

### Fixed
- Front-camera photos taken without flash no longer come out grainy and washed while flash photos look clean. The still frame was allowed a 60 fps range, so the camera picked a very short exposure with huge gain (about ISO 7500 effective); it now follows the preview's own range.
- Deep Night photos from the camera's night engine now carry their details (lens, aperture, shutter, ISO, date, place) in the stamp.
- The own-merge Night mode limits the number of frames and the shutter time when your hand is shaking, instead of merging twelve blurry frames.

### Added
- DEEP NIGHT box in the stamp: a small bordered label in every layout, shown together with the other items.
- Rough place name in the stamp ("Shah Alam, Selangor"), worked out on the phone from a bundled city list. Nothing is looked up online and no permission is added. A switch shows coordinates instead. City data: GeoNames, CC BY 4.0.
- Never-lose-a-shot safety net: every shot is journalled when its first copy is saved. If the app is closed while a photo is still being finished, the next launch keeps that copy and tells you.
- New Settings page: one solid sheet with sections (Photo, Stamp, Privacy, Help and app, Advanced), a "Photo intelligence" card that shows what runs automatically, and an Advanced fold for rare options and the comparison tests.
- First-run welcome for fresh installs (existing installs skip it).
- New interface, first stage (opt-in): a cleaner top band, a tool tray, a mode carousel (swipe the bar or the picture) and a Look and tone dock. Turn it on with the "New interface" switch at the top of Settings. After two launches that fail to draw, the app falls back to the classic screen by itself.
- Each photo's record now logs how far the saved exposure drifted from the viewfinder.

### Changed
- Scene detection is always on and has no setting.

### Known issues
- This is a beta. Several changes could only be tested on the build server, not on a phone. Please report anything odd with Diagnostics > Report a problem.
- The new interface is only its first stage: the viewer, editor, player and landscape layout still use the classic design.
- Place names rely on a bundled list. If you see coordinates instead of a name, tell me.

## [3.0.0-beta.1] - 2026-11-25

First build of the 3.0 line. The camera, quick sheet and stamp upgrades are in; the full interface redesign and the new Settings page come in the next betas.

### Changed
- The quick sheet is now a solid panel. While it is open the shooting controls step aside and the viewfinder shrinks into the strip above it, so ratio and grid changes stay visible. Choices are equal-sized 48 dp circles, long labels become pills, and large text stacks the rows.
- "JPEG 4:3" now shows once, in the format pill. The lens name shows only while you drag the zoom dial.
- Smooth, purposeful motion: the sheet rises from the format pill, a yellow ring slides between choices, the pill pulses when its value changes, flash icons cross-fade, and error banners slide in. All of it is skipped when your phone's animation setting is off and during 60 fps video.
- Scene detection is always on and its setting is removed.
- Dim front-camera selfies: a dark face gets a little extra exposure, and at high ISO on a steady phone three or four frames are merged. A switch in Settings > Phone > Testing turns this off.

### Added
- Flash for the front camera in Deep Night: an Off/On screen-light chip that lights the screen before the capture.
- New stamp styles: AMOLED black bar, colour-adaptive bar, gallery mat border, frosted corner pill and a centered signature layout. Optional 35mm-equivalent focal length, pipeline tag, date and time, rounded-coordinate place tag (no lookup) and your own signature line. Framed Ultra HDR photos now keep their HDR look, and the badge is sharp at any resolution.
- Deep Night photos now save a capture record too, and Diagnostics counts record failures.

### Fixed
- Mirrored selfies kept as the camera's own file now open upright in the in-app viewer and editor.
- Timer selfies keep their face-weighted exposure.
- The preview is no longer rebuilt in the middle of a capture.
- Tap-to-meter uses the same zoomed-view frame as face metering.
- The update check uses the current Android package-info calls.

### Known issues
- This is a beta: the redesign and the new Settings page are still to come, and several changes could only be tested on the build server, not on a phone. Please report anything odd with Diagnostics > Report a problem.

## [2.19.3] - 2026-11-24

### Changed
- Front-camera selfies in dim light now take one frame metered on your face and keep exactly what the camera collected. The old path cut the exposure by 1.1 stops and then lifted the shadows, which produced noisy, crushed, painterly selfies. The effect on picture quality is not yet confirmed on the phone, so please compare a dim selfie against your usual camera and send a report.
- A new quick sheet opens from the format pill, with General and Pro tabs. Timer, ratio, format and grid are in General. Ultra HDR, quality, Burst HDR strength and the viewfinder aids are in Pro.
- Settings now has three tabs: Smart, Stamp and Phone. Controls that were shown twice (flash, ratio, RAW/JPEG, aids) now have one home each.
- The timer has a home on the camera screen: the format pill shows it, and the sheet sets it.
- The header reads Settings, the chip reads Burst HDR, and the info icon is labelled About.

### Added
- Every photo now saves a small record of how it was taken (exposure, frames, noise and edge modes, timings), shown in Diagnostics. It holds no personal data and keeps the newest 200 shots.
- Settings > Phone > Testing has two switches: the front low-light route and mirroring by the file's orientation tag. Turn the first off to get the previous front-camera behaviour back.

### Fixed
- Choosing Off in the flash settings no longer lights the torch for a moment on the way.

### Known issues
- Burst HDR can still render dim scenes darker than the viewfinder on the back camera. Turn it off for now.
- Tap-to-meter may land slightly off-centre when zoomed in. It is being checked.
- Mirrored selfies kept as the camera's own file rely on an orientation tag. If a gallery shows one flipped, turn off the mirror-by-tag switch in Testing.

## [2.18.1] - 2026-11-23

### Changed
- New names throughout the app. The night engine is now **Deep Night** (the Night chip reads "Deep"), the burst-merge HDR is now **Burst HDR**, and the looks category is now **Studio**, with Soft Natural, Deep Shadow, Cream and Studio Classic replacing the old names.
- Saved-photo notes now say "Night merge" and "Burst HDR". Photos taken earlier keep the text they were saved with.
- Your saved looks and settings carry over unchanged.

### Known issue
- In dim light, Burst HDR can render shadows darker than the viewfinder shows. Turn Burst HDR off for now. A proper fix is being designed.

## [2.18.0] - 2026-11-23

### Changed
- Sharper, cleaner photos: sharpening now works on brightness only and runs before film grain, so it no longer amplifies grain or colour noise or fringes coloured edges.
- Night, Burst HDR and Realistic keep their colours: street lamps, skin and sky no longer shift hue when the shadows are lifted.
- Exposure fusion blends in linear light, with fewer halos around bright edges.
- Saturation, vibrance and the shadow/highlight weighting now use a P3 brightness weighting, so looks shift slightly compared with 2.17.
- The viewfinder match no longer clips colour channels separately when it brightens.
- Photos are tagged with the colour space they really have.

### Fixed
- Long manual exposures (up to 30 s) no longer time out.
- Ultra HDR gain maps are dropped when a lens warp or close-up crop changed the picture's geometry, instead of lighting the wrong areas.

### Security
- Safer updates: the update check rejects malformed or oversized update information, and an update is refused with a clear message if the downloaded file is for another app or signed with a different key.

## [2.17.20] - 2026-11-23

### Fixed
- Fixed crashes and lost shots in RAW merge, camera start/stop and background processing.
- Photos now save correctly on Android 8-9.
- The camera recovers when another app takes it.

### Changed
- Exposure is now a true stop.
- Clearer permission and busy-shutter feedback.

## [2.17.19] - 2026-11-22

### Added
- New Settings layout: switch rows, grouped sections and details on tap.

### Changed
- True Colour works in Display P3 and keeps the Ultra HDR file when nothing needs fixing.

### Fixed
- Scene detection start-up.

## [2.17.18] - 2026-11-22

### Added
- Adaptive Deep Night.
- ML Kit scene detection.
- Arc sliders.

### Changed
- Pro mode redesigned.

## [2.17.17] - 2026-11-22

### Changed
- First build signed with the new release key.

## [2.17.16] - 2026-11-22

### Added
- Night chip.
- Look picker.
- Ratio picker.

### Changed
- Video now records at 16:9.

## [2.17.15]

### Added
- Close-up mode.
- Tone sliders.
- Thumb-zone toggles.
- More hints.

### Fixed
- Black viewfinder.
