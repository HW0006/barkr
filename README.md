# Barkr — on-demand dog walking

Barkr is a mobile-first web app for booking dog walks: pick your dog, choose
Walk / Run / Hike and a duration, get matched with a nearby walker, and watch
the walk happen with live updates, a route tracker, and a post-walk rating +
tip flow.

**Live demo:** https://heidi-barkr.netlify.app/

The whole app is a single `index.html` — no build step, no dependencies to
install. It works out of the box with built-in demo data, and can optionally
persist dogs, walkers, and bookings to [Supabase](https://supabase.com).

## Run it locally

Just open `index.html` in a browser, or serve the folder:

```bash
python3 -m http.server 8000
# then visit http://localhost:8000
```

## Set up the Supabase backend (optional)

Without this, the app runs in demo mode (in-memory data, resets on reload).
With it, added dogs and confirmed bookings are saved, and the walker list +
walk history load from your database.

1. Create a free project at https://supabase.com (any name/region).
2. In the Supabase dashboard, open **SQL Editor**, paste the contents of
   [`supabase-setup.sql`](supabase-setup.sql), and click **Run**. This creates
   the `dogs`, `walkers`, and `bookings` tables, seeds 3 demo walkers, and
   enables Row Level Security so the public anon key can read all three tables
   and insert into `dogs` + `bookings`.
3. Go to **Settings → API** and copy your **Project URL** and **anon public**
   key.
4. Open `index.html`, find the `SUPABASE CONFIG` block near the top of the
   script, and paste your values:

   ```js
   const SUPABASE_URL = 'https://your-project.supabase.co';
   const SUPABASE_ANON_KEY = 'your-anon-key';
   ```

5. Reload the page. Bookings you confirm now appear in the `bookings` table
   (check **Table Editor** in Supabase), and dogs you add appear in `dogs`.

> Note: the anon key is safe to ship in a public web page — Row Level
> Security (set up by the SQL above) is what controls access. Never put the
> `service_role` key in this file.

## Deploy on GitHub Pages

1. Create a GitHub repository (e.g. `barkr`) and push this folder's contents
   (`index.html`, `README.md`, `supabase-setup.sql`) to the `main` branch.
2. In the repo, go to **Settings → Pages**.
3. Under **Build and deployment**, choose **Deploy from a branch**, select
   `main` and `/ (root)`, and save.
4. After a minute or so, your app is live at
   `https://<your-username>.github.io/barkr/`.

If you set up Supabase, remember to paste your URL + anon key into
`index.html` before pushing (step 4 above).
