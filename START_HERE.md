# envelope-tool: start here

A static web app (Vite + TypeScript) for editing, visualising and auditioning BBC Micro `ENVELOPE` / `SOUND` parameters, with Web Audio playback modelled on the MOS and the SN76489. Live at https://bitshifters.github.io/envelope-tool/.

| | |
|---|---|
| GitHub | https://github.com/bitshifters/envelope-tool (public) |
| Local path | D:\bitshifters\envelope-tool (moved from OneDrive\BEEB\Projects\envelope-tool on 2026-11-22) |
| Branch | main (only branch) |
| Last commit | 2026-05-12: Add debugging traces and notes. |

## What's in here
- `src/` - `main.ts` (UI), `envelope.ts` (MOS envelope model), `audio.ts` (Web Audio, LFSR noise), `visualizer.ts`, `presets.ts`, `style.css`.
- `index.html`, `vite.config.ts` (`base: "./"`), `tsconfig.json`, `package.json`.
- `debug/` - jsbeeb-captured SN76489 register traces (`trace-env1..4.json`) and `envelope-tool-debug-notes.md`: the ground truth the model is checked against.
- `.github/workflows/pages.yml` - deploys to GitHub Pages on every push to main.
- `BBC_Microcomputer_Advanced_User_Guide.pdf`, `BBCUserGuide-1.00.pdf` - reference manuals in the root.
- `node_modules/`, `dist/` - gitignored.

## Build and run
- `make`: `npm run build` (tsc typecheck + Vite build into `dist\`), running `npm install` first if `node_modules` is missing. Tested 2026-11-22, works.
- `make dev`: dev server with HMR; `make preview`: serve the built `dist\`; `make install`; `make help`.
- Tools: Node/npm (on PATH).
- Deploy: push to main; the Pages workflow publishes.

## Local changes
- None: working tree clean, no stashes, no snapshot branches.

## Status and next steps
- Working and deployed. Last work (2026-05) made the model MOS-faithful (volume formula, attenuation, noise-mode tracking, AR=0 behaviour) and added debug traces.
- `debug/envelope-tool-debug-notes.md` documents the remaining differences between the tool and the real OS output; no TODO file.

## See also
- README.md (features, development), CLAUDE.md.
- D:\bitshifters\bitshifters.github.io (the group site).
