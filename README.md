# Isle Tycoon

A tropical property-trading board game for 2–4 players, human or bot. Buy islands, build villas and resorts, trade, mortgage and auction until one tycoon is left afloat.

It's a static site with no build step: everything lives in `public/`.

## Run locally

```bash
npm run dev        # serves public/ at http://localhost:3000
```

## Deploy to Vercel

**Option A: from GitHub (recommended)**
1. Push this folder to a GitHub repository.
2. On vercel.com, choose **Add New → Project** and import the repository.
3. Leave the framework preset as **Other**. `vercel.json` already sets the output directory to `public`.
4. Click **Deploy**. Every push to the main branch redeploys automatically.

**Option B: from the command line**
```bash
npm run deploy     # runs `vercel --prod`; log in when prompted
```

## Project layout

```
public/
  index.html             the whole game (HTML, CSS, JS)
  favicon.svg            app icon
  manifest.webmanifest   lets players install it as an app
vercel.json              Vercel config (output dir, headers)
package.json             dev and deploy scripts
```

Saved games are kept in the player's browser (localStorage).
