# Tripwise: plan trips together with real data

A multi-page web app for planning a group trip. Pick a destination, add places, vote with friends, and get a day-by-day plan that is checked against **real road times, sunrise/sunset and the weather forecast**. Split expenses and get a smart packing list.

Stack: React 19 + React Router + Vite (client), Node + Express (server), Leaflet maps. No API keys needed. No sample data: everything comes from live services or from what you enter.

## What most trip planners lack, and what this fixes

| Common gap | What Tripwise does |
|---|---|
| Plans look fine but are impossible (too many stops, long drives) | **Reality check**: real road legs (OSRM) are turned into clock times per day. Days are marked Easy / Busy / Over, with warnings. |
| They ignore daylight | Warns when outdoor stops end after sunset. |
| They ignore weather | Forecast for the trip dates (or typical weather from the last 3 years if far away). Warns about rain and suggests swapping a wet day with a drier one. |
| Groups argue in chat | Shared trip code, **voting** on places, live updates every 5 s. |
| Money gets awkward | Expenses in any currency, **live conversion**, and a settle-up that minimises the number of payments. |
| Best month to go is a guess | Climate by month from real archive data with a comfort score. |
| Packing lists are generic | Suggested from the forecast and your planned stops. |
| Plans are locked in the app | Export to calendar (.ics), print stylesheet. |

## Run it (Node 18 or newer)

Open **Command Prompt** (not PowerShell, which may block npm scripts) in the project folder:

```
npm run setup
npm start
```

Open http://localhost:4000.

If you want PowerShell, run once: `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`.

Needs internet (live data). To let friends join on the same Wi-Fi, they open `http://<your-PC-IP>:4000` (allow Node through the Windows firewall). Run `npm test` for the 20 server tests.

Dev mode (two terminals): `npm run dev:server` and `npm run dev:client`, then open http://localhost:5173.

## Syllabus map

- **HTML5 / CSS**: semantic layout, CSS variables, grid/flex, dark mode, print and responsive styles, drag and drop API.
- **JavaScript / ES6**: modules, async/await, destructuring, Blob downloads, localStorage/sessionStorage.
- **React / JSX**: components, hooks (custom `useAsync`, `useDebounced`, `useInterval`), context, router, error boundary.
- **REST API / Node.js**: Express routes, middleware, proxying and caching, JSON file storage, tests.

## Data sources (free, no key)

Open-Meteo (geocoding, forecast, archive), Wikipedia (summaries and nearby places), OSRM (road routing), open.er-api.com with frankfurter.dev fallback (exchange rates), REST Countries, OpenStreetMap tiles via Leaflet.

## Algorithms (server/lib/algo.js)

- Haversine distance.
- Stop ordering: nearest neighbour then 2-opt improvement.
- Clustering places into days by location.
- Expense settlement: greedy minimum cash flow; split in integer cents so totals always match.

## Main API routes

`GET /api/destination`, `/api/places/nearby`, `/api/places/search`, `/api/weather`, `/api/rates`, `POST /api/route`, and `/api/trips` (create, join, stops, votes, plan, autoplan, optimize, expenses, settlement, checklist).

## Viva questions

- **Why a server?** To proxy APIs (Wikipedia needs a User-Agent), cache responses, combine calls, and store shared trips.
- **How do friends see updates?** Polling every 5 s with a revision number; only changed data is returned.
- **What if a live service is down?** Each source fails independently; routing falls back to an estimated distance, flagged as estimated.
- **How is the plan "real"?** Road time between stops plus visit durations gives clock times, compared with sunset and rain forecast.
- **Why 2-opt?** Nearest neighbour is fast but leaves crossings; 2-opt removes them.
- **Accessibility?** Keyboard "Move to" menu as an alternative to drag, visible focus, reduced-motion support.

## Honest limitations

- Trips are protected only by the trip code (anyone with it can edit).
- Free public APIs have rate limits; OSRM is a demo server.
- Visit durations and the "outdoors" flag are set by you or guessed.
- Storage is a JSON file: fine for a project, not for many users.

## Having a problem?

Built by **Pehal**. Contact: [pehalgs@gmail.com](mailto:pehalgs@gmail.com). The app also has a Contact and help page (`/contact`).

Common fixes:
- `npm` blocked in PowerShell: use Command Prompt, or run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`.
- "Can't find package.json": you are one folder too high; `cd` into the folder that contains `client` and `server`.
- Searches show nothing or "couldn't reach live data": check your internet; the free public services can also be busy, so retry in a minute.
- Port 4000 busy: close the other Tripwise window, or run `set PORT=4100` then `npm start`.
