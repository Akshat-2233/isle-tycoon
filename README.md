# Isle Tycoon

A tropical property-trading board game for 2–4 players. Buy islands, build villas and resorts, trade, mortgage and auction until one tycoon is left afloat.

Play on one device (pass-and-play, with or without bots) or **online with friends**, each on their own device.

It's a static site with no build step: everything lives in `public/`. Online play uses [Supabase](https://supabase.com) (free tier is plenty).

## Turn on online multiplayer (about 5 minutes)

1. **Create a Supabase project** at supabase.com → *New project*. Any name and region; save the database password somewhere.
2. **Create the table:** in the project, open *SQL Editor* → *New query*, paste everything from [`supabase.sql`](supabase.sql), and click *Run*.
3. **Copy your keys:** *Project Settings* → *API*. Copy the **Project URL** and the **anon public** key.
4. **Paste them into [`public/config.js`](public/config.js):**
   ```js
   window.ISLE_CONFIG = {
     supabaseUrl: 'https://abcdefgh.supabase.co',
     supabaseAnonKey: 'eyJhbGciOi...'
   };
   ```
   The anon key is designed to be public, so it's fine to commit it.
5. Commit and push. Vercel redeploys on its own.

Until `config.js` is filled in, the game still works on one device; the *Play online* section just says it isn't switched on.

## How online games work

- Open **New game**, set the seats, and click **Create room**. Your first *Human* seat is you; other *Human* seats become open seats.
- Send friends the link (it ends in `#ROOMCODE`). They open it, type a name, and click **Take seat**. Or they can type the code under **Join room**.
- The host clicks **Start game** once every seat is filled, or turns empty seats into bots.
- Everyone sees dice, moves, purchases, auctions and trades live. Each player can only act on their own turn, bids and trade offers included.
- Bots are run by one of the connected players' browsers, so they keep playing as long as someone is online.
- If a player drops out, anyone else can hand their seat to a bot; they can take it back when they return. Reloading the page rejoins the same seat.

Rooms are open to anyone who has the link or code, and there are no accounts, so it's meant for casual games among friends.

## Run locally

```bash
npm run dev        # serves public/ at http://localhost:3000
```

## Deploy to Vercel

1. Push this folder to GitHub.
2. On vercel.com: **Add New → Project**, import the repository, keep the framework preset as **Other**, and click **Deploy**.

Or from the command line: `npm run deploy`.

## Project layout

```
public/
  index.html             the whole game (HTML, CSS, JS)
  config.js              Supabase URL and anon key for online play
  favicon.svg            app icon
  manifest.webmanifest   lets players install it as an app
supabase.sql             one-time database setup for online play
vercel.json              Vercel config (output dir, headers)
package.json             dev and deploy scripts
```
