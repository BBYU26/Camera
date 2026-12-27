# Working on this repository

This file is for Claude Code sessions. The project is built in Claude Code cloud sessions, and this repository is the whole working space.

Where the rest is:
- [README.md](README.md): the folders, the checks, publishing, setting up a cloud environment and what stays out of the repository.
- [PLAN.md](PLAN.md): the lessons, the decisions, the known issues and the accuracy rules.
- [trainer/DATA-FORMAT.md](trainer/DATA-FORMAT.md): every data file's format, and the writing style.
- [trainer/app/scenes/README.md](trainer/app/scenes/README.md): how to write an effects-lab scene.

## Nothing personal

This repository and everything in its history is public, for good. This rule wins over every other instruction about attribution, notes or descriptions.

- No names, email addresses, places, dates of outings, or anything about a person: not in files, code comments, branch names, commit messages, pull requests, or anything a workflow prints. Write "the owner" or "the reader" when a person has to be mentioned.
- No links to Claude chats, sessions or projects, and no "Requested by" line. The `Co-Authored-By` line for Claude is fine. A pull request description ends with "🤖 Generated with [Claude Code](https://claude.com/claude-code)" and nothing after it.
- No photos, and no details read from them. Photos attached to a chat stay in the chat. (They may have lost their settings data; the trainer's My photos tab reads the originals.)
- `tools/check-private.sh` catches the obvious cases in files. It can't read commit messages or pull requests, so read those yourself before pushing.
- This repository stands alone. Don't mention the owner's other projects or repositories here.

## Working with the owner

- Write in plain English, recommendation first and then the reason, in short paragraphs. Say what you checked, what you assumed and what still needs checking.
- One message often holds several requests: do all of them. If a request is unclear, say how you read it.
- The owner does the live testing on a phone, a laptop and the camera. End every change with a short list of what to check.

## Every change

1. Never commit to `main` or push to it. Make a branch (`feat/…`, `fix/…`, `chore/…`) and open a pull request. Use these names even when the cloud session starts you on a `claude/…` branch: leave that one unused. Open an ordinary pull request, not a draft. Leave it open: the owner merges it, and a merge to `main` publishes the site.
2. Assign the pull request to BBYU26 and give it at least one existing label (`enhancement`, `bug` or `documentation`). Give it a clear title and a full description.
3. Commit as `BBYU26 <127560404+BBYU26@users.noreply.github.com>`, never with another name or address.
4. Run `bash tools/check.sh` before every commit. CI runs the same gate on every pull request and on every push to `main`. A pushed branch with no pull request gets no CI run.
5. Read `git diff --cached` before every commit, looking for anything the first section rules out. After committing, run `git log -1 --format=fuller`: the author and the committer must both be the identity above, and the message must hold no private link. Amend the commit before pushing if not.
6. Edit files with the Edit tool. Scripted rewrites of source files (`sed -i`, Python) have corrupted code before.
7. If you notice a defect while working, fix it in the same change or tell the owner about it plainly.
8. These documents go out of date. Check pull requests and CI with `gh api` before you rely on them.
9. For anything bigger than a small fix, have separate agents review the change. Fix what they find, then have a fresh review check the fixes. Stop after three review passes in all, even if the last one still found something: fix what it found, test it yourself, and say what the last pass raised. Use Sonnet agents for simple jobs such as searches, link checks and mechanical edits.

## What goes in

- Fujifilm's own text and diagrams never go in the repository. `reference/manual/` and `reference/diagrams/` are git-ignored, and `tools/fetch-manual.sh` downloads them on the machine that needs them.
- Write explainers in your own words from the official manual page, and link to that page. Never copy the manual's wording.
- Label anything that doesn't come from Fujifilm as advice. In the Care tab, an item is `from: 'fujifilm'` only when a Fujifilm page it cites says it. Anything else is `from: 'advice'` and names its sources.

## In a cloud session

Repo-local git settings don't travel, and a cloud session's default git identity is Claude's. So set the identity at the start of each session:

```sh
git config user.name "BBYU26"
git config user.email "127560404+BBYU26@users.noreply.github.com"
```

The cloud's own git settings also sign every commit with the cloud's key. That's expected: the signature holds no email address.

The cloud blocks the GitHub CLI's GraphQL calls, so `gh pr create`, `gh pr view` and `gh issue` fail. The REST API works. Write the description to a file outside the repository first, then:

```sh
gh api repos/BBYU26/Camera/pulls -f title="…" -f head="$(git branch --show-current)" -f base=main -F body=@/tmp/pr-body.md --jq .number
gh api repos/BBYU26/Camera/issues/NUMBER/assignees -f 'assignees[]=BBYU26'
gh api repos/BBYU26/Camera/issues/NUMBER/labels -f 'labels[]=enhancement'
gh api repos/BBYU26/Camera/commits/$(git rev-parse HEAD)/check-runs --jq '.check_runs[] | [.name, .status, .conclusion] | @tsv'
```

The cloud also refuses to delete branches on GitHub and to change the repository's settings, Pages included, so don't try either.

GitHub Pages sometimes fails on its own side, and the publish job retries up to three times. If publishing failed even so, read the failed job's log first (`gh api repos/BBYU26/Camera/actions/jobs/JOB_ID/logs`). If the failure is on GitHub's side, start a fresh run on `main`, then check that https://camera.bobbyyu.me serves the new files:

```sh
gh api -X POST repos/BBYU26/Camera/actions/workflows/pages.yml/dispatches -f ref=main
```

CI uses Node 24, but the cloud's default is Node 22. Node 24 is in `/opt/node24/bin`. Put it first on `PATH` in the same command: `PATH=/opt/node24/bin:$PATH bash tools/check.sh`.

If a command can't reach a website (curl says `CONNECT tunnel failed, response 403`, or Chrome says `net::ERR_TUNNEL_CONNECTION_FAILED`), the host isn't on the environment's allowed list. Ask the owner to add it (README.md, "Setting up a cloud environment").

## Testing in a browser

There is no claude.ai copy of the trainer, and sessions don't make claude.ai artifacts for this
project. Check the work in this repository, in a headless browser, and on the live site,
https://camera.bobbyyu.me.

The page is static: open `trainer/index.html` in headless Chrome. `$CHROME_PATH` (`/usr/bin/google-chrome`)
is a small script that starts the cloud's pre-installed Chromium. Chrome needs `--no-sandbox` when run
as root, as cloud sessions are. This works in the cloud:

```sh
"$CHROME_PATH" --headless=new --no-sandbox --use-angle=swiftshader --enable-unsafe-swiftshader \
  --disable-component-update --force-prefers-reduced-motion --virtual-time-budget=8000 \
  --window-size=1350,660 --screenshot=/tmp/shot.png "file://$PWD/trainer/index.html#lab"
```

- Chrome prints error lines about dbus and the GPU. They're harmless.
- For scripted checks (element positions, clicking through the views, timing a slider drag), use
  Playwright. It is pre-installed: `require('playwright')` works from any directory, and
  `chromium.launch({ args: ['--use-angle=swiftshader', '--enable-unsafe-swiftshader'] })` draws WebGL.
  Don't install another copy: it won't find the browser.
- three.js comes from cdnjs.cloudflare.com and the fonts from Google Fonts. Without network access to
  those hosts the 3D camera stays empty. README.md lists the hosts to allow.
- WebGL needs `--use-angle=swiftshader --enable-unsafe-swiftshader` when there is no GPU.
- `--force-prefers-reduced-motion` stops the 3D view from animating, so screenshots repeat exactly.
- `requestAnimationFrame` never runs under `--dump-dom`, so anything drawn in an animation frame is
  missing there. Take a `--screenshot` with `--virtual-time-budget=8000` instead.
- A screenshot of a scrolled page comes out blank. To check layout, such as the sticky header or the
  phone lab picture, read element positions with `getBoundingClientRect` from a script instead. Use
  `--window-size=390,844` for a phone.
- To look at effects-lab pictures, a small harness page can load `app/exposure.js`, `app/lab.js` and
  the scene files. Keep it in a scratch folder outside the repository and load the files by their full
  `file://` paths, so it can't be committed by mistake. It then calls
  `new Lab(canvas).render({ scene, focal, n, t, iso, error, focus, support, filter })`, which takes the
  settings `main.js` passes. `error` is the exposure error in stops (0 for a correct exposure) and must
  be a number, or the picture comes out black. Add `{ fast: true }` as a second argument for the
  half-size picture drawn while a slider is dragged.

How the work has been checked so far, to keep the same standard:
- Each new lab scene was looked at as a contact sheet: six pictures side by side, covering the
  settings in the scenes README, "Checking a scene". Zoom and aperture drags were timed.
- Phone-width layout was checked from element positions.
- The 3D model was checked twice against the manual's parts diagrams.
- Every sentence in the Care tab was fact-checked against its source.

## Code notes that aren't obvious

- The lab caches each layer by scene and focal length, so every zoom step redraws every layer of the
  scene. A slow layer makes the Zoom slider feel sticky, so keep layer drawing cheap.
- After clearing a layer, `lab.js` paints one almost-transparent pixel and clears it again. Chrome
  sometimes keeps a cleared canvas's old pixels otherwise. Keep that line.
- In `model.js`, the bevel in `_rbox` grows a box outward by its bevel size (1.5 mm by default). A part
  placed on a box's nominal face ends up buried. The body's real surfaces are the side walls at ±66.25,
  the top of the top plate at 76 and the base at −1.5.
