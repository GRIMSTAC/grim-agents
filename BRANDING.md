# GRIM Agents - branding layer

GRIM Agents is GRIMSTAC's fork of [nanocoai/nanoclaw](https://github.com/nanocoai/nanoclaw) (MIT, (c) the NanoClaw authors - see `LICENSE`):
isolated, container-per-agent workers with scheduling, tool permissions, memory and approved channels. It is the engine behind **GRIMSTAC Agents**.

| Changed | Where |
|---|---|
| Installer colours: NanoClaw cyan/navy -> GRIMSTAC ember/ink | `setup/lib/theme.ts` |
| Installer splash (GRIM AGENTS block letters, replaces the lobster mascot) | `assets/setup-splash.txt` |
| Icons, README logo (official GRIMSTAC mark + generated wordmark) | `assets/`, `brand/` |
| README header | `README.md`, `README_ja/ko/zh.md` (logo line only) |

**Not renamed on purpose:** the `nanoclaw` package/CLI (`ncl`), `NANOCLAW_*` env vars, container image names and the on-disk data layout.
Renaming them would conflict with every upstream merge and break existing installs and the `/add-*` skills.

## Taking upstream releases, fixes and features
All GRIM-only files live in `.grim/`, `brand/`, `BRANDING.md` and a few small edits listed above, so upstream merges are normally clean.
```
.grim/sync-upstream.sh --check        # what's new upstream, latest release tag, files likely to conflict (changes nothing)
.grim/sync-upstream.sh                # merge upstream into sync/upstream-<date>, then run .grim/brand-check.sh
.grim/sync-upstream.sh --tag vX.Y.Z   # merge one specific upstream release instead of the branch tip
```
- A weekly GitHub Action (`.github/workflows/grim-sync.yml`) does the same and opens a PR to `main`; on conflicts it opens an issue instead of guessing.
- `.gitattributes` keeps GRIM's brand binaries (icons, logo, theme) if upstream edits the same files; `brand-check.sh` fails the sync if a merge ever undoes the branding.
- GRIM work goes on `main`; upstream-tracking refs (`upstream/*`, and `dev` in the OpenCode/browse forks) are never committed to.

## Must be resolved before we ship / recommend this fork
1. **Upstream services.** `src/community-portal/*` talks to `portal.nanoclaw.dev` and the README advertises a NanoClaw account (per-agent Slack apps).
   Those are upstream's hosted services, not part of the fork. Decide whether to keep, disable or replace them for GRIM Agents.
2. **Self-referencing text.** The README quick-start prompt and docs links still point at `nanocoai/nanoclaw` / `docs.nanoclaw.dev`; point them at our docs once they exist.
3. Branding changes here were not run through the NanoClaw test-suite (no pnpm install done on this machine).
