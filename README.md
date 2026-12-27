# X-T5 trainer

An interactive trainer for the Fujifilm X-T5 camera with the XF18-135mm lens: a 3D camera, a working copy of its menus, and an effects lab that shows what each setting does to a photo. It is live at **[camera.bobbyyu.me](https://camera.bobbyyu.me)**.

It's an unofficial study aid, not made by or connected with Fujifilm. Official guides: the [X-T5 owner's manual](https://fujifilm-dsc.com/en/manual/x-t5/index.html) and Fujifilm's [quick start guide](https://www.fujifilm-x.com/en-gb/learning-centre/quick-start-guide-fujifilm-x-t5/). The trainer links to both from its top bar.

## What's here

| Folder | What it holds |
| --- | --- |
| `trainer/` | The site, a static web page: 3D camera, working menus, effects lab, presets, creative shots, lessons, kit, care, photo stats. Self-contained, so this is the only folder that is published. |
| `trainer/data/` | All the explainer content (controls, menus, lessons, presets, creative shots, kit, care), kept apart from the code. The format is in [trainer/DATA-FORMAT.md](trainer/DATA-FORMAT.md). |
| `trainer/app/` | The code: exposure maths, 3D model, camera screen, effects lab, EXIF reader. |
| `trainer/app/scenes/` | The effects lab's scenes. How to write one is in [its README](trainer/app/scenes/README.md). |
| `tools/` | The checks, `photo-stats.js` (photo statistics from the command line) and `fetch-manual.sh`. |
| `reference/` | Notes on the lens, accessories and EXIF tags, each fact with its source, and one CC0 sample photo. |

[PLAN.md](PLAN.md) holds the lessons, the design decisions, the known issues and the accuracy rules. [CLAUDE.md](CLAUDE.md) holds the rules for Claude Code sessions, which build this project.

## Opening the trainer

**Online:** [camera.bobbyyu.me](https://camera.bobbyyu.me).

**From disk:** double-click `trainer/index.html`. The 3D view and the fonts load from the internet (three.js r128 from cdnjs, Google Fonts); everything else works offline.

## Checks

```sh
bash tools/check.sh                       # the full gate: private details, syntax, data cross-checks, exposure maths, EXIF reader
node tools/photo-stats.js path/to/photos  # summary of the photos in a folder (add --files for one line per photo, --csv for a spreadsheet)
bash tools/fetch-manual.sh                # download the official manual into reference/manual/ (local only)
```

## Publishing

GitHub Pages publishes the `trainer/` folder, and nothing else, every time `main` changes. The workflow in `.github/workflows/pages.yml` runs the checks first, so a failing check never goes live.

Settings it needs, all outside the files:
- **Settings > Pages > Source:** GitHub Actions.
- **Settings > Pages > Custom domain:** `camera.bobbyyu.me`, with **Enforce HTTPS** ticked once GitHub allows it.
- **DNS**, at the registrar for bobbyyu.me: a `CNAME` record named `camera` with the value `bbyu26.github.io.`

GitHub Pages sometimes fails on its own side, so the publish step tries up to three times before it gives up, which can take up to about half an hour. When a retry works, the run is green, but the failed try inside it still shows its error: that's expected. If all three tries fail, open the repository's **Actions** tab, choose **Check and publish the trainer** and click **Run workflow** on `main`. That always publishes the latest `main`. (**Re-run failed jobs** also works, but only use it on the latest run: re-running an older run would put an older version of the site back.) A failed run keeps its red ✗ on that commit even after a later run publishes the site, so check the site itself.

## Setting up a cloud environment

Claude Code cloud sessions need this once, to push branches, open pull requests and test the page.

1. Give the Claude GitHub App access to this repository.
2. In the environment's settings at claude.ai/code, keep network access on Limited, leave "Allow package managers" ticked, and paste these into Allowed domains, one per line:

   ```
   cdnjs.cloudflare.com
   fujifilm-dsc.com
   fujifilm-x.com
   www.fujifilm-x.com
   dl.fujifilm-x.com
   camera.bobbyyu.me
   ```

   `cdnjs.cloudflare.com` serves three.js, which the 3D camera needs. The four Fujifilm domains serve the manual and Fujifilm's guides. `camera.bobbyyu.me` is for checking the live site.

   To re-check the Care tab's other sources, add these too, when that's needed:

   ```
   hoyafilter.com
   snapshot.canon-asia.com
   cam.start.canon
   id.canon
   www.which.co.uk
   www.fujifilm-houseofphotography.com
   www.fixationuk.com
   support.d-imaging.sony.co.jp
   helpguide.sony.net
   onlinemanual.nikonimglib.com
   petapixel.com
   ```

The project installs no packages and uses no keys or secrets.

## What stays out

This repository is public, and so is everything in its history.

- **Photos and personal details.** `.gitignore` keeps photo files out, and `tools/check-private.sh` fails the checks on the obvious cases: a name, an email address, a private link, a key or a photo. It can't catch everything, so every change is read as well. The trainer's My photos tab reads photos on your own device and uploads nothing.
- **Fujifilm's own text and drawings.** `reference/manual/` and `reference/diagrams/` are git-ignored; `tools/fetch-manual.sh` recreates them on any machine.

The sample in `reference/samples/` is the first 256 KB of a CC0 photo from Wikimedia Commons, used to test the EXIF reader. Its source is in [reference/fujifilm-exif-tags.md](reference/fujifilm-exif-tags.md).
