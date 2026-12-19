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

1. `scripts/decode-images.sh` restores the photos and the favicon from base64
2. `next build` produces the fully static site (`out/`)

The live URL is shown in the Vercel project dashboard.

## Run it locally

```bash
bash scripts/decode-images.sh   # one-time: restore photos + favicon from base64
npm install
npm run dev                    # development server → http://localhost:3000
```

Production static export: `npm run build` — the ready-to-host site is written to `out/`.

## Why are the photos stored as `.b64` files?

To keep this repository 100 % plain text, the seven photos and the favicon are
stored as base64 text in `assets-b64/`.
`scripts/decode-images.sh` converts them back to normal binary files — the
Vercel build does this automatically before every build.

## Structure

| Path | Purpose |
|---|---|
| `app/` | Next.js App Router entry — layout, page, global styles, favicon |
| `components/site.tsx` | The entire one-page site |
| `assets-b64/` | Photos + favicon, base64-encoded (text-safe storage) |
| `public/images/` | Photos (created by `scripts/decode-images.sh`) |
| `scripts/decode-images.sh` | Restores the photos and favicon from base64 |
| `vercel.json` | Vercel build command (decode images, then build) |

## Site content

- Hero — *Pâtisserie Lanjaron, depuis 1968* + WhatsApp order button
- Happy Hour banner — crêpe, gaufre ou pancake au chocolat à 49 DH (16h–19h)
- Notre carte — Fondant au chocolat, Opéra « version Lanjaron », Pastillas Prestige, Douceurs marocaines
- Spécial Ramadan — sélection salée ftour
- Vos grandes occasions — traiteur & événements (demande de devis)
- Où nous trouver — adresse & horaires, Maârif, Casablanca
