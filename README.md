# Pâtisserie Lanjaron — Website

One-page website for **Pâtisserie Lanjaron** — pâtisserie fine, chocolaterie,
glacerie et traiteur in the Maârif district of Casablanca, a family business
since 1968.

Built with **Next.js 16**, **React 19** and **Tailwind CSS 4**, exported as a
fully static site and auto-deployed to Vercel.

## Deployment — Vercel

This repository is connected to **Vercel**: every push to `main` is built and
deployed automatically. The build command lives in `vercel.json` and runs two
steps:

1. `scripts/fetch-images.sh` restores the photos and the favicon (see below)
2. `next build` produces the fully static site (`out/`)

The site is live at: **https://patisserie-lanjaron-two.vercel.app**

## Where do the photos come from?

This repository was created through a text-only API, so the photos are not
committed here as full files. `scripts/fetch-images.sh` restores them before
every build, using two possible sources:

1. **Network (default):** the photos are stored as base64 text chunks on
   [paste.rs](https://paste.rs) — the chunk URLs and SHA-256 checksums are
   hardcoded in the script. The chunks are downloaded, concatenated,
   checksum-verified and decoded into `public/images/` and `app/favicon.ico`.
2. **Local (offline):** if a file `assets-b64/<name>.b64` exists in the
   repository, the script uses it instead of the network.

The build fails loudly if any checksum does not match, so a broken photo can
never reach a deployment silently.

## Run it locally

```bash
bash scripts/fetch-images.sh   # restores photos + favicon (network mode)
npm install
npm run dev                    # development server → http://localhost:3000
```

Production static export: `npm run build` — the ready-to-host site is written to `out/`.

## Structure

| Path | Purpose |
|---|---|
| `app/` | Next.js App Router entry — layout, page, global styles, favicon |
| `components/site.tsx` | The entire one-page site |
| `public/images/` | Photos (created by `scripts/fetch-images.sh`) |
| `scripts/fetch-images.sh` | Restores the photos and favicon (paste.rs chunks or local base64) |
| `assets-b64/` | Optional local base64 copies of the photos (offline mode) |
| `vercel.json` | Vercel build command (fetch images, then build) |

## Site content

- Hero — *Pâtisserie Lanjaron, depuis 1968* + WhatsApp order button
- Happy Hour banner — crêpe, gaufre ou pancake au chocolat à 49 DH (16h–19h)
- Notre carte — Fondant au chocolat, Opéra « version Lanjaron », Pastillas Prestige, Douceurs marocaines
- Spécial Ramadan — sélection salée ftour
- Vos grandes occasions — traiteur & événements (demande de devis)
- Où nous trouver — adresse & horaires, Maârif, Casablanca
