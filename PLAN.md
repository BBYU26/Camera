# X-T5 trainer: plan

The trainer is live at https://camera.bobbyyu.me. The 3D camera, the menus, the effects lab, the presets, the creative shots, the kit, the care pages and the photo statistics are built. Lessons 0 to 2 are written. Lessons 3 to 11 are titles and goals, each written after the one before has been tried with a real camera.

Decisions: photos first, movies later. Explainers are simplified in our own words and link to the official pages. Firmware 4.32 (the manual covers 4.30). The trainer is a static web page, not a desktop program.

## Who it's written for

Someone who owns the X-T5 with the XF18-135mm lens and took photos on a Google Pixel 8 Pro before. So each idea starts from what the phone used to decide, and shows it (diagrams, the 3D camera, the effects lab) rather than describing it.

| | |
| --- | --- |
| Body | Fujifilm X-T5: 40 MP APS-C sensor (1.5× crop), in-body stabilisation, dial-based controls |
| Lens | XF18-135mm F3.5-5.6 R LM OIS WR: 27–206 mm full-frame equivalent; widest aperture f/3.5 at 18 mm, narrowing to f/5.6 at 135 mm; optical stabilisation (OIS); weather-resistant (WR) |
| Before | Google Pixel 8 Pro |

## Approach

The camera is learned in short lessons. Each lesson has three parts:

1. **Learn it in the trainer**: the controls for that lesson are explained and can be tried.
2. **Shoot it**: a 10–20 minute assignment with the real camera that uses only what the lesson covered.
3. **Debrief**: the photos and questions from the assignment shape the next lesson.

Each lesson opens with a "what your Pixel did for you here" bridge. The Pixel decided most things on its own and merged several frames into each photo (HDR+, Night Sight). The X-T5 records one exposure and lets you choose every setting, so the bridge says which choice used to be automatic.

Practice photos stay on the photographer's own devices, never in this repository. The My photos tab reads a folder on the device and uploads nothing.

## The trainer (one web page)

**3D camera.** A model of the X-T5 with the 18-135 attached, built from simple shapes. It is recognisable but not photorealistic, and carries no Fujifilm logos. You can rotate and zoom it. Clicking any control opens a card that explains what the control does, what its positions are, what it changes in the photo, and a suggested starting setting, with a link to the manual page. The dials turn, and the camera's screen reacts. For example, setting the shutter speed dial to A and the aperture to f/8 shows "A mode" and what the camera now decides for you.

**Working menu.** The model's screen shows the real menu structure: the same tabs and item names as the X-T5 manual, navigated with the virtual MENU/OK, DISP/BACK and focus stick, or by clicking. Every item gets an explainer card: what it does, the options, the visible effect, and a starting setting. All item names are there. Each lesson fills in the explainers for its own items, and items not covered yet are marked with the lesson that covers them.

**Effects lab.** A simulated scene shows how each setting changes the picture:
- aperture: depth of field (background blur)
- shutter speed: motion blur on a moving subject, and camera shake
- ISO: noise
- exposure compensation: brighter or darker picture
- focal length: framing and perspective, from 18 to 135 mm
- later: white balance, film simulations, dynamic range and tone

The blur and exposure use real optics maths for this sensor and lens (APS-C, the 18–135's actual aperture limits), so the numbers mean the same as on the camera. The scene itself is stylised. Film-simulation previews will be approximations, labelled as such: the real comparison is on the camera.

**Practical details.**
- The source of truth is the files in `trainer/`. GitHub Pages publishes that folder, so the page opens on a phone next to the camera.
- Explainer text lives in data files separate from the 3D and menu code, so adding a lesson only adds content.
- Lesson progress and ticks are saved in the browser, under this site's address. They don't leave the device.

## Lessons

| # | Lesson | Covers |
| --- | --- | --- |
| 0 | Day one | Charge, card in slot 1, FORMAT, DATE/TIME, IMAGE QUALITY (FINE+RAW), firmware version, diopter |
| 1 | Body tour | Every physical control on the 3D model; STILL/MOVIE switch; EVF vs LCD and the eye sensor; VIEW MODE; DISP/BACK |
| 2 | The exposure dials | Aperture ring and aperture switch, shutter speed dial, sensitivity (ISO) dial, and how their "A" positions make P, A, S or M mode; front and rear command dials; the zoom's changing maximum aperture |
| 3 | Getting exposure right | Exposure compensation dial, PHOTOMETRY (metering), histogram, AEL, ISO AUTO SETTING |
| 4 | Focus | Focus mode selector (S/C/M), FOCUS AREA, AF MODE, focus stick, FACE/EYE and SUBJECT DETECTION, AFON (back-button focus), MF ASSIST |
| 5 | Drive dial | S, CL, CH, BKT, HDR, ADV. (advanced filters), panorama; SHUTTER TYPE; SELF-TIMER |
| 6 | Image look I | RAW vs JPEG/HEIF, FILM SIMULATION, WHITE BALANCE |
| 7 | Image look II | DYNAMIC RANGE, TONE CURVE, COLOR, SHARPNESS, CLARITY, GRAIN EFFECT, COLOR CHROME; saving looks as custom settings (C1–C7) |
| 8 | Night and low light | Lens OIS and IS MODE, slowest safe hand-held speed, auto ISO limits, tripod long exposures (T and B), LONG EXPOSURE NR, self-timer, keeping lights from burning out |
| 9 | Make it yours | Q menu, Fn buttons, MY MENU, touch screen, dial lock |
| 10 | After the shot | Playback, RATING, in-camera RAW CONVERSION, transfer to phone, backup |
| 11 | Optional | Movie mode; flash |

## Why things are the way they are

- **Presets** (tab "Presets"). One preset per kind of photography, mapped onto the camera's seven custom-settings banks:
  - C1 street and travel, C2 wildlife (birds in flight and animals), C3 landscape and architecture, C4 night and low light, C5 free, C6 close-ups of plants and flowers, C7 conferences and events.
  - C5 is empty on purpose, kept for something later. Don't fill it unless asked. Portraits go on C1, which already has face and eye detection and the same auto ISO; a tip there says what to change. The golden-hour portrait scene stays in the effects lab without a preset.
  - Animals and birds share a bank because they differ mainly in the dials, which banks don't store. In the menus only the subject type changes, and that is on the Q menu. Night has a hand-held and a tripod dial set.
  - Each preset splits into dial rows (physical, not stored in a bank) and menu rows (saved in the bank), and every row has a reason and a tick box. "Apply to the trainer" sets the virtual camera, so you can walk the menus.
  - Every preset gives a value for all the bank settings, and every dial set lists the focus lever and the OIS switch, because a setting one preset leaves out carries over from the bank saved before it. `tools/check-data.js` enforces it. Settings the preset changed carry a gold dot.
  - The menu settings are grouped by the camera's sub-menus and in its order, so you can work down the list with the camera in hand. The page does this from the menu files; the order was checked against the manual.
  - AUTO2 goes up to ISO 6400 in C1 and C6 (the camera's own default is 3200), because 3200 is often too low for a safe hand-held shutter speed in dim light. The lab's AUTO2 is 6400 too. C4 uses 12800, the most auto ISO allows. C1 says to switch to C4 after dark, C4 says it suits dim interiors, and C4 also says to turn exposure compensation back to 0.
  - C1 uses PROVIA/STANDARD with no grain, because true colour suits the widest range of street and travel scenes; the muted CLASSIC CHROME look is named there as an alternative. C4 is set for hand-held shots: SELF-TIMER and AF ILLUMINATOR are OFF, and the self-timer row says to choose 2 SEC on a tripod.
  - C3 has tips for shooting towards the sun, for scenes wider than 18 mm, for snow and for dark woodland, where its f/8 and ISO 250 are too slow to hold by hand. The sun tip follows Fujifilm's warning, on the Care tab, to keep the sun itself out of the frame.
  - C1, C2 and C7 use AF MODE WIDE/TRACKING with the focus lever on C, so focus stays on the subject after a half-press. C6 keeps SINGLE POINT, because up close the exact spot in focus matters most.
  - All of them record FINE+RAW, lossless compressed RAW and JPEG. C2 says what that costs: Fujifilm's specifications list 21 frames in a 15 fps burst with lossless RAW + JPEG, against 119 with JPEG alone.
  - Every preset sets AF POINT DISPLAY to ON, WRAP FOCUS POINT to DISABLE and PRE-SHOT to OFF. PRE-SHOT stays off in C2 because it needs the electronic shutter, which can bend fast wings; a tip there says how to turn it on for an animal sitting still or a bird about to take off.
  - The manual's metering page says PHOTOMETRY only takes effect with face and subject detection both off, so those rows in C1, C2 and C7 say it has no effect there and to just tick it. That note sits under the setting's name, because on a phone the "Why" column is off the side of the screen. `tools/check-data.js` checks that it matches each preset's detection rows.
- **Swapping C1 and C2** (on the Presets tab). The manual's list of button jobs has RECALL CUSTOM 1 SETTING (press for C1, press again for the settings from before) but nothing for C2 to C7, so the page shows how to load C2 and swap the two with Fn1, with SELECT CUSTOM SETTING on Fn2 for the other banks. It also lists the dials that differ between the two presets, because the buttons don't turn those.
- **Kit** (tab "Kit", plus the filter on the 3D lens). Covers a Hoya Super Pro1 67 mm UV(0) filter, NP-W235 batteries, a K&F Concept dual charger and a Neewer grip. The effects lab shows the filter's one visible downside: ghost reflections of bright lights at night.
- **My photos** (tab "My photos", and `tools/photo-stats.js`). Reads the settings in X-T5 JPEG, RAF and HEIF files from a folder, on the device, and charts them. It shows focal length, aperture, shutter, ISO, mode, film simulation, white balance, dynamic range, focus, drive, orientation and time of day, plus rules of thumb about lenses and about exposure compensation left on. "Download spreadsheet" (or `--csv`) gives one row per photo as a CSV file, made on the device; the browser itself keeps only the last summary. The reader decodes every field correctly on a real X-T5 sample (`reference/samples/`).
- **Care** (tab "Care"). How to look after the camera: after each outing, storing it, rain, cold, heat and sun, cleaning, the sensor, and a small care kit. Each card says whether it comes from Fujifilm or is advice, and links its sources.
- **A lab scene for each preset.** Applying a preset opens its own scene in the effects lab, for example a city street for C1 or a conference talk for C7. The lab's sidebar groups the controls, and dragging a slider draws a quicker half-size picture.
- **Menu icons.** The camera's MENU shows a column of icons, not tab names, so the trainer's menu has the same icons in the same order, each with its name underneath. Highlight an icon (◀ from the menu, or tap it) and the card says what that tab is for and what each setting in it does, with a link to each one. The wrench holds the six set-up tabs, as on the camera, and the playback menu shows a shorter column: playback, wrench and network. Each item's card also shows which icon it sits under.
- **Set-up folders.** The wrench opens a list of six folders titled SET UP, as the camera does. ▶ or MENU/OK opens a folder, ◀ or BACK goes back to the list, and each folder has its own card. Three folders have the camera's names: SOUND SET-UP, SCREEN SET-UP and SAVE DATA SET-UP.
- **The lab explains A.** The auto maths copies the camera: auto ISO stops at the AUTO limit (800 for AUTO1), so switching ISO to A can make a picture darker than a high manual ISO did, and shutter A picks a slow shutter that can blur. That can look like a fault, so the lab says why:
  - When the picture is more than ⅔ stop off, a box under the sliders says how far off it is (from the exposure compensation, when that is set), which A setting is stuck at a limit, which settings are set by hand, and what to change. A button puts all three on A.
  - When the camera's shutter choice blurs the picture through shake or a moving subject that is in the picture, and the picture isn't also too dark, the box says so and how to keep it sharp. It only offers a source of light with at least a stop to give, and only suggests OIS when OIS alone would stop the shake.
  - The box doesn't change while a slider is being dragged. When it does change, the page (or the side panel) scrolls so that the control in use stays where it was.
  - The ISO slider says "at limit" when auto ISO is at its limit. Changing scene keeps the manual settings, and the box flags a bad exposure instead.
- **The lab flags exposure compensation.** The Camera tab's dial is the same setting, and the trainer keeps it between visits, so it is easy to leave behind.
  - When exposure compensation changes the picture by more than a stop, the box says it is the cause and a button sets it back to ±0. The change is measured against the same settings at ±0, so the box says nothing where the dial does nothing (M with ISO set by hand) or where the camera is at a limit and can't follow it.
  - Within half a stop of the dial, the box quotes the dial, since shutter, aperture and ISO move in ⅓ stops. Up to a stop stays quiet, so the night preset's −⅔ raises no flag.
  - When the camera can follow the compensation only part of the way, the paragraph on the missed brightness starts "If you do want −3, …", so the two paragraphs read as two choices rather than opposite advice.
  - The box blames the compensation only when the picture really is off the meter the dial's way. When the same settings at ±0 would miss that way too (a fast shutter at night), it says the compensation is part of why, and by how much ±0 would miss.
  - The Exposure reading under the picture also says what the compensation is set to, wherever the camera follows it.
- **Shots to try in each lab scene.** Under each scene's description, "Try a shot" buttons set the lab for one goal, such as sharp cars at night or freezing the cyclist. Each sets shutter, aperture, ISO, auto ISO limit, exposure compensation, zoom, focus and tripod, so it comes out the same whatever was set before. The UV filter stays as it is, so the ghosts in night scenes still follow it.
  - Each shows a note labelled as advice, plus how to set it on the camera; that line is written from the same settings.
  - Where a C1–C7 preset covers the shot, the shot uses its dials; in a preset's scene, a shot on auto ISO uses that bank's AUTO limit (except "Less grain", whose point is AUTO1).
  - The notes say what each shot costs. Sharp cars at night needs ISO 12800 and is still 0.6 stop dark; 1/500 s would be 1.6 stops dark. Freezing the cyclist at night is 2 stops dark. Bright sun keeps the waterfall to 1/60 s, so the note mentions an ND filter, which isn't in the kit.
  - The note changes only when a shot is pressed or the scene changes, so it never moves the sliders while one is dragged.
- **Creative shots** (tab "Creative"). Double exposure (the camera's MULTI EXPOSURE), light streaks, light painting, panning and zoom burst. Each has a demo to play with, what to bring, the settings to copy, the steps, what the camera saves and what to set back afterwards.
  - The double exposure demo works like the camera: take shot 1, press MENU/OK, line shot 2 up over the ghost of shot 1, finish with DISP/BACK, then compare the four ways of blending.
  - Each shot starts from an existing preset (C4, or C1 for panning). It lists all the dials, because banks don't store them, and only the menu settings to change or check, in the camera's order. Nothing uses C5.
  - The settings are a list of cards rather than a table, so on a phone the reasons aren't off the side of the screen.
  - The effects lab has a scene for light streaks, with three shots to try. A second scene, for panning, shows only in the Creative tab.
  - The double exposure, light painting and zoom burst demos are drawings of the idea. The other two are real effects-lab pictures, with this lens's optics.
  - The kit has no tripod or flash. Each shot that needs a steady camera offers a wall instead of a tripod, and none needs a flash.

## Check on the camera (things the manual text could not settle)

When one of these has been checked on a real camera, update the 3D model or the explainer, and remove it from this list.

- The marked range on the exposure compensation dial, and where the lock buttons sit on the ISO and shutter speed dials.
- Where the white marks for the drive dial and the STILL/MOVIE dial are. The diagrams don't show them, so the 3D model puts both at the back, facing you; move them if the camera differs.
- The marks printed on the zoom ring (is 135 marked?), whether the aperture ring has f-numbers, and which side of the barrel the two switches are on.
- On-screen labels for IMAGE SIZE (L/M/S), RED EYE REMOVAL, the ACROS/MONOCHROME filter variants, the FACE/EYE and SUBJECT DETECTION sub-options, the volume levels, and the CONNECTION MODE spelling ("TETHERSHOOTING").
- The front command dial's default role in each mode, and the focus stick's default press and tilt roles.
- Whether USB CARD READER mounts the card on Linux (the manual covers only Windows and macOS).
- Whether the battery door opens with a Neewer grip fitted.
- RECALL CUSTOM 1 SETTING on Fn1: whether, with C2 loaded, the second press brings C2 back (the manual only says it restores the previous settings), and whether that still works after the camera has been switched off and on. Also what SELECT CUSTOM SETTING shows when it is on a button; the manual doesn't say.
- MULTI EXPOSURE, which the manual leaves open: whether it goes back to OFF after a picture, whether FINE+RAW keeps the RAW of each separate shot, whether it is greyed out with the drive dial off S (the last two are what X-T5 owners report), and whether a custom-settings bank stores it.
- Panning with the XF18-135: whether the O.I.S. switch is better ON or OFF. The panning page says ON, as Fujifilm does for its GFX cameras; Canon says to switch it off, unless the lens has a special mode for panning. Nothing found is about this lens.
- Whether the filter has a front thread, and whether the lens hood fits over it at 18 mm.
- The set-up folders under the wrench: what the title says once you are inside a folder (the trainer shows the folder's name), whether ◀ and BACK both go back to the list of folders, and where ▲ and ▼ go past the first or last folder (the trainer runs on into the next icon's settings).
- In P with ISO on A: whether program shift (rear dial) can pick a shutter speed slower than MIN. SHUTTER SPEED while ISO is still below its limit. The lab lets it: its P mode raises ISO to suit the aperture the shifted program picked, then runs the shifted program again at that ISO, which closes the aperture and leaves the shutter only part of the way to the minimum.
- On T, whether the rear command dial steps in ⅓ stops between 2 and 4 seconds (2.5 s, 3 s). The lab's "Light trails" note says about 3 seconds would land on 0; the lab's own T choices are only 2, 4, 8, 15 and 30 seconds.
- The menu's icon column: whether a MY icon shows while MY MENU is empty, and whether firmware 4.32 still labels the language item 言語/LANG.
- Which of the presets' menu rows a custom-settings bank really stores (the bank's EDIT/CHECK list shows it). Check AF MODE first: C1, C2 and C7 rely on it for tracking, and the manual pages on custom settings, autofocus, the Q menu and saving settings don't say whether a bank stores it. The manual doesn't say it for IMAGE QUALITY, RAW RECORDING, SELECT JPEG/HEIF, AF POINT DISPLAY, WRAP FOCUS POINT and PRE-SHOT either, but every preset uses the same values for those, so it makes no difference to the photos. Any row the bank turns out not to store should say so, like the "set once" rows.
- What the camera shows for PHOTOMETRY in C2 and C7. In C1 it shows a face icon and can't be changed. C7 also uses face detection, so it probably shows the same; C2 uses subject detection, and the manual doesn't say what appears.
- Whether ISO AUTO SETTING's AUTO1, AUTO2 and AUTO3 limits (maximum ISO and MIN. SHUTTER SPEED) are saved per bank or shared by all banks. The presets are written to work either way: C1 and C6 set AUTO2 the same way, and the S-mode banks (C2, C7) don't use AUTO3's minimum speed.

## Known issues (noted in reviews, not fixed yet)

- **Zoom dragging.** The lab caches layers by scene and focal length, so every step of the Zoom slider redraws the whole scene. In a software renderer a drag step took between 34 and 96 ms: close-up 96, landscape 71 and portrait 65, the rest under 50. A real graphics chip is faster. If Zoom feels sticky, fix it in the engine. In this projection, zooming is a pure scale about the centre of the frame, so during a drag the cached layers can be scaled, then redrawn sharp at the end of the drag.
- **Header height.** `--hdr` holds the header's height, which the Care headings and the phone lab picture sit under. It is measured only at load and on resize. If the Google Fonts swap changes the header's height after load, they could sit a few pixels off. This hasn't been reproduced. A `ResizeObserver` on the header would cover it.
- **Care scroll position.** A reload at a `#care/<section>` address scrolls to the top of that section, and so does coming back to the page from another site. It should keep the reader's place. This happens because `careAt` starts empty on a fresh load, and the scroll runs after the browser restores the position. Low severity; the fix is optional.
- **Moving subject out of the picture.** Zoomed in past about 45 mm in the park (55 mm for the waterfall, 95 mm for the night-city cars), the moving subject leaves the picture, but its row in the lab's readings still rates its blur. The "why" box already checks this with `lab.targetPoint(…).inFrame`; the row could do the same. The check uses one point on the subject, so part of it may still show.
- **Keyboard focus under the pinned picture.** In one column (narrower than 1000 px), the lab picture stays pinned under the header, and a control reached with Tab or Shift+Tab can sit hidden behind it, because the browser counts it as on screen. After the "Put shutter, aperture and ISO on A" button, focus moves to the shutter's A toggle and is scrolled clear, in both layouts; ordinary Tab doesn't do that. A `scroll-padding-top` matching the header and picture would fix it. It only affects a keyboard on a narrow window.
- **Red text on light pages.** The site's red links and small red labels have a contrast of about 3.7 to 1 on the light background; 4.5 to 1 is the usual minimum for small text. The Creative tab's links and tile labels use a darker red. The other tabs still have the old one.
- **RAF and HEIF files.** The My photos reader decodes X-T5 JPEGs correctly; it was tested on a real sample. RAF and HEIF reading was written from the format specifications and hasn't been tried on real files. Check the numbers against the camera the first time.

## Accuracy rules

- Every explainer is written in our own words from the official manual page for that item, and links to it. Nothing is copied verbatim.
- Advice that isn't in the manual (suggested starting settings, rules of thumb) is labelled as advice.
- The menu is checked against the camera's firmware version, because firmware updates add menu items.

## Sources

- Owner's manual (HTML): https://fujifilm-dsc.com/en/manual/x-t5/index.html
  - Parts of the camera: https://fujifilm-dsc.com/en/manual/x-t5/about_this_camera/parts/
  - Menu list: https://fujifilm-dsc.com/en/manual/x-t5/introduction/menu_list/
  - Firmware updates (how to check your version): https://fujifilm-dsc.com/en/manual/x-t5/technical_notes/firmware_version/
- Quick start guide: https://www.fujifilm-x.com/en-gb/learning-centre/quick-start-guide-fujifilm-x-t5/
