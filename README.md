# Peak Tap Washington

A map game about Washington's 50 tallest peaks. You get a peak's name, tap where you think it is, and score by how close you land.

**Play it:** https://salvineco.github.io/peak-tap/

- **Daily:** five peaks that change at midnight, scored out of 1,000, with a streak.
- **Practice:** unlimited rounds from the top 10, top 25 or all 50.
- **Peaks:** a searchable map and list of every peak.
- **Board:** a shared leaderboard for the daily game, today and all time. Link straight to it with `#board`.

On a phone, add it to your home screen to get an app icon and play offline. In Safari, that's Share, then Add to Home Screen. In Chrome, it's Install or Add to Home screen in the menu.

The whole game is one self-contained page (`index.html`), so it needs no build step and no server code.

## Leaderboard

Scores are stored in a free Supabase project. `supabase/leaderboard.sql` sets up the table and its rules: anyone can read the board and post one score per device per day, nobody can edit or delete scores, and each device's id stays private. The game uses the project's publishable key, which is designed to be public.

Supabase pauses free projects after a week of little activity, so `.github/workflows/keep-leaderboard-awake.yml` reads the board every 3 days. If the leaderboard is ever offline, the game still works and the Board tab says so.

## Sources

- Peaks and heights: the [Lidar/dGPS Washington Top 100 list](https://www.countryhighpoints.com/the-lidar-dgps-washington-top-100-list/) by Eric Gilbertson and Kyle Bretherton (2017–2024).
- Locations: Wikipedia and © OpenStreetMap contributors.
- Terrain: USGS GMTED2010 and Natural Earth. The snow and valley colors are illustrative.
- Lettering: Barlow, under the SIL Open Font License.
