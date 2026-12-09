# Vault conventions — RD Personal Management

This repo is the **git-backed second brain** (Obsidian-compatible). The Librarian agent writes here; every edit is a reversible git commit. Governance rule satisfied: the vault is git-backed, so Librarian edit access is **enabled**.

## Layout
- `Notes/` — one reference note per captured item (article / tweet / reel / page).
- `Dating/` — dating / dating-app notes (carved out of Notes on user request 2026-11-04; same `.md` note format + frontmatter as Notes/).
- `Tasks/Inbox.md` — actionable items captured from links, plain checkboxes.
- `Daily/` — (optional) daily logs / weekly summaries from other agents, routed via the Librarian.

## Reference notes
- Format: **`.md`** (plain Markdown) — **user-confirmed 2026-12-08**: switched back from `.qmd` (Quarto markdown, used 2026-07-02 → 2026-12-08) so Obsidian indexes every note natively and the graph view covers them. All existing notes were renamed; the design spec was updated to match.
- Filename: `Notes/YYYY-MM-DD-<slug>.md` (date = capture date).
- YAML frontmatter: `title`, `source` (URL), `captured` (date), `tags: [...]`, `kind: reference | actionable | both`.

## Actionable links
- Appended to `Tasks/Inbox.md` as: `- [ ] task (source-link 2026-07-02)`.
- A single link may produce **both** a reference note and a task (the Librarian decides, flags ambiguous to the Chief of Staff).

## Sport (training log)
- `Sport/Sport Dashboard.md` — the at-a-glance view (this week, 4-week trends, latest sessions, today's plan, PBs). The Fitness Coach keeps it current.
- `Sport/Running/`, `Sport/Gym/` — one note per session: `YYYY-MM-DD-<slug>.md` from `_templates/run.md` / `_templates/gym.md` (`.md`, same as every other vault note).
- Data in via Telegram-forwarded sessions (manual) for now; Strava/Strong auto-import pending user green-light.

## People (dossiers)
- `People/` — one sheet per person: `People/<name-slug>.md` from `_templates/person.md`; `People/INDEX.md` is the directory.
- The user sends a fact ("Julien: fact…") via WhatsApp/Telegram; the Librarian appends it to that person's Timeline (dated bullet, verbatim-faithful) and updates Summary/Key facts when it sharpens the picture. Sheet auto-created on first mention.
- Frontmatter: `name`, `aliases` (nickname/name variants for matching), `tags: [person]`, `created`, `updated`.
- Dates in the Timeline use capture date; `Sources` records the channel (e.g. WhatsApp via RDP-30).

## Git
- Local working copy is the source of truth; `origin` (GitHub) backs it up and syncs devices.
- The Librarian commits each edit with a clear message. Push uses Git Credential Manager (GitHub auth required).
