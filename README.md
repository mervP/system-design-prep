# System Design Prep

My system design practice for Senior Engineering Manager and Director interviews. Every design follows one template and is self-reviewed against a senior architect's checklist. The repo publishes itself as a website with MkDocs Material and GitHub Pages.

## Structure

```
system-design-prep/
├── docs/
│   ├── index.md                         # site home page
│   ├── designs/
│   │   ├── index.md                     # catalogue: every design and its status
│   │   └── rate-limiter.md              # one file per design, made from the template
│   ├── playbook/
│   │   ├── design-template.md           # the template every design starts from
│   │   ├── architect-review-checklist.md# scoring rubric and red flags
│   │   └── estimation-cheatsheet.md     # back-of-envelope numbers
│   ├── assets/diagrams/                 # exported diagrams, one folder per design
│   └── tags.md                          # auto-generated tag index
├── scripts/new-design.sh                # creates a new design from the template
├── mkdocs.yml                           # site config and navigation
├── requirements.txt
└── .github/workflows/deploy.yml         # publishes the site on every push to main
```

## Workflow for each design

1. Do a 45-minute cold attempt on a whiteboard.
2. Create the page:
   ```bash
   ./scripts/new-design.sh "Notification system"
   ```
   This copies the template to `docs/designs/notification-system.md`, fills in the title and date, and adds it to the site navigation.
3. Write it up section by section. Sections 1–8 are the interview core, 9–16 the architect deep checks, 17 the leadership lens, 18 your delivery notes and self-score.
4. Score it with `docs/playbook/architect-review-checklist.md`.
5. Update the `status` and `confidence` in the front matter and the row in `docs/designs/index.md`.

## Run the site locally

```bash
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
mkdocs serve
```

Open http://127.0.0.1:8000. Mermaid diagrams render in the site and on GitHub.

## Publish to GitHub Pages

1. Push this repo to GitHub with `main` as the default branch.
2. The workflow in `.github/workflows/deploy.yml` builds the site and pushes it to a `gh-pages` branch.
3. In the repo, go to **Settings → Pages**, set the source to **Deploy from a branch**, and pick `gh-pages` / root.
4. Set `site_url` and `repo_url` in `mkdocs.yml` to your GitHub username.

If the repo is public, so is the site. Keep employer names, internal numbers and anything confidential out of the designs.
