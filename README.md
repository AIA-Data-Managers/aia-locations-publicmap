# AIA Locations Map (public campus map)

Plain-file copy of the public campus map for Find AIA on Your Campus
(athletesinaction.org/campus/campus-list). Visitors load these files from GitHub Pages,
not from script.google.com, so phones signed in to more than one Google account never
see Google's "Sorry, unable to open the file" error (tracker ticket 24).

## How it works
- The map code and data still live in the Apps Script project "AIA Locations Map (Public)".
  The 5 a.m. Eastern refresh in the staff project writes the data.
- `.github/workflows/publish.yml` runs at 6:17 a.m. and 11:17 a.m. Eastern (and on every push
  or by hand from the Actions tab). `scripts/fetch.sh` copies these from the Apps Script web app:
  - `map.js` (map code + public data), `places.js` (city search list), `colleges.js` (college list)
  - `map-test.js` and `colleges-test.js` (the same, plus the 3 test movements near OKC)
- If a copy looks wrong, the run fails and the last good files stay live.
- Nothing private is here: these are the same files the public web app already serves.

## Embed on the AIA site
```html
<div id="aia-locations-map"></div>
<script src="https://aia-data-managers.github.io/aia-locations-publicmap/map.js" async></script>
```
Test page: `https://aia-data-managers.github.io/aia-locations-publicmap/test.html`. Plain preview: `https://aia-data-managers.github.io/aia-locations-publicmap/`.
If the AIA site uses a Content Security Policy, `script-src` must allow the Pages host.

## Making a change
Edit the Apps Script project and deploy a new version on the same deployment (never a new
deployment), then run "Publish map" here by hand, or wait for the next scheduled run.
