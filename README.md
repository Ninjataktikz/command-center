# Command Center — GitHub Pages deploy kit

This folder publishes the **Bhatti & Sons Command Center** dashboard to the web,
free and permanently, on GitHub Pages. Once set up, every update goes live
automatically when you push.

**Live URL will look like:** `https://<your-github-username>.github.io/command-center/`

---

## What's in here

| File | What it is |
|------|-----------|
| `index.html` | The dashboard itself — one self-contained file (works offline too). |
| `deploy.sh` | One command that creates the repo, pushes, and turns on Pages. |
| `update.sh` | Push a new version after you replace `index.html`. |
| `.github/workflows/deploy.yml` | Auto-deploys to Pages on every push. Don't edit. |

---

## Fastest path — automated (recommended)

You need two free tools once: **git** and the **GitHub CLI** (`gh`).

1. Install git → https://git-scm.com/downloads
2. Install GitHub CLI → https://cli.github.com
3. Log in once:
   ```bash
   gh auth login
   ```
   (Choose: GitHub.com → HTTPS → login with a browser.)
4. From inside this folder, run:
   ```bash
   ./deploy.sh
   ```
   That's it. It creates a public repo named `command-center`, pushes these
   files, enables Pages, and prints your live URL. First build takes ~1 minute
   (watch the repo's **Actions** tab).

   Want a different repo name? `./deploy.sh my-name`

### Updating later
Replace `index.html` with a fresh copy, then:
```bash
./update.sh
```
The site redeploys itself. (Under the hood it's just `git push` — the Actions
workflow does the rest.)

---

## No command line? Manual path (5 clicks)

1. On github.com: **+ → New repository** → name it `command-center` → **Public** → **Create**.
2. On the new repo page: **Add file → Upload files** → drag in `index.html`
   (and, if you want auto-deploy, the `.github` folder too) → **Commit changes**.
3. **Settings → Pages** → Source: **Deploy from a branch** → Branch **main**, folder **/(root)** → **Save**.
4. Wait ~1 min, refresh that page — your live URL appears at the top.
5. To update: open `index.html` in the repo → pencil icon → paste new contents → commit. (Or re-upload the file.)

---

## For a coding agent (Claude Code, etc.)

> Task: Deploy the static site in this folder to GitHub Pages under the user's
> account. `index.html` at the repo root is the entire site — no build step, no
> dependencies. Prefer `./deploy.sh` (uses `gh`). If `gh` isn't authenticated,
> run `gh auth login` interactively first. Confirm the deploy by fetching the
> Pages URL from `gh api repos/{owner}/{repo}/pages --jq .html_url` and checking
> it returns HTTP 200. The included Actions workflow handles redeploys on push;
> do not add a Jekyll build or other tooling — this is a single flat HTML file.

---

## Notes

- **This is a snapshot.** The dashboard shows the numbers baked into `index.html`
  at export time. When the business numbers change, get a fresh `index.html`,
  drop it in here, and run `./update.sh`.
- **Custom domain** (optional): in the repo's **Settings → Pages → Custom domain**,
  add e.g. `ops.bhattiandsons.com` and create a CNAME DNS record pointing to
  `<username>.github.io`. Not required — the `github.io` URL works forever.
- The dashboard's internal nav links (Binder, Start Here) are inert in this
  single-page build. Ask for "the full site" bundle to make every link live.
