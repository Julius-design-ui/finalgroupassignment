# VROOM Advanced Assignment — Updated Build

A responsive, student-built streaming catalogue and learning platform concept. This project is a front-end demonstration; it does not provide real streaming subscriptions or user accounts.

## Pages (five HTML files)
- `index.html` — demo sign-in/register screen and home page with a featured title plus separate Movies, Series, Documentaries and Educational sections.
- `browse.html` — all 14 titles, category shortcuts, live search, type and genre filters, and sorting.
- `details.html` — selected title information, Add/Remove from My List, YouTube sample embed and a direct publisher-video fallback link.
- `my-list.html` — saved titles, search, category filtering, sorting, CSV export, printing, individual removal and clear-all.
- `about.html` — Learning Centre, W3Schools, MDN, freeCodeCamp and Khan Academy links, help/FAQ, troubleshooting, contact demonstration form, privacy notes, technology explanation and video credits.

## Bootstrap and responsive layout
Bootstrap 5.3.3 is linked on all pages. The Learning Centre resource cards use Bootstrap `.row`, `.g-3` and responsive `.col-12`, `.col-md-6`, and `.col-xl-3` grid classes. The project also uses Bootstrap containers, buttons, form controls, form selects and spacing/width utilities alongside the custom CSS Grid, Flexbox and media queries.

## Catalogue check
`catalogue.json` contains exactly 14 unique titles: 4 Movies, 6 Series, 2 Documentaries and 2 Educational videos. Cards are generated dynamically from the JSON data. The app retrieves the file using the Fetch API and displays loading or error feedback.

## My List and demo profile
My List uses browser `localStorage`, so it remains after refresh in the same browser. The demo profile also stays in that browser. No password, payment information or sensitive credentials are requested. Clearing browser site data resets the local demo profile and list.

## Video and attribution
The catalogue titles are sample entries. The videos are third-party sample/educational videos, not full episodes of the fictional catalogue titles. Videos are embedded from YouTube and the details page provides an external link to the original video if embedding is blocked. The About page lists video and learning-resource sources. Third-party content remains the property of its publishers.

## Run locally in Sublime Text (Windows)
1. Extract the ZIP into a new folder.
2. Open the extracted folder in Sublime Text.
3. Double-click `START_VROOM.bat`.
4. Keep the server window open and visit `http://localhost:5500/index.html`.

If the `py` command is unavailable, open Command Prompt in this folder and try `python -m http.server 5500`. Do not open the HTML file directly: Fetch needs a local web server.

## Public hosting — compulsory assignment requirement
The assignment requires a public website URL as well as this source ZIP. Upload the contents of this project folder (not the ZIP itself) to a public static host such as GitHub Pages, Netlify or Vercel. Keep the HTML files, `styles.css`, `app.js` and `catalogue.json` together in the published root. Then open the public URL in a private/incognito window and test every page, image, video link, search/filter, form and My List action. The lecturer must not need to sign in or request permission.

## Submission checklist
- [ ] Public URL works without login or permission request.
- [ ] Test public URL in an incognito window and on a phone-sized screen.
- [ ] Confirm all 14 catalogue cards and four categories appear.
- [ ] Test search, category/genre filters and sorting.
- [ ] Add/remove titles and refresh to confirm My List persistence.
- [ ] Test Details page and original-video fallback links.
- [ ] Test demo form validation and feedback.
- [ ] Include this ZIP as the source-code backup.
- [ ] Prepare the assignment report, references/attribution and group contribution log.


## VROOM About, video and reviews update

- About & Help now includes the requested VROOM introduction, advanced feature overview, FAQs, local-demo contact form, privacy note, technology summary, learning links and video credits.
- Title Details embeds a YouTube video only when a matching title/topic link is supplied and provides an external fallback link. Playback requires an internet connection; publishers or school networks may restrict embedding.
- The generic Big Buck Bunny sample/demo video and unrelated placeholder previews have been removed from fictional catalogue titles.
- Fictional VROOM Original titles without a genuine matching trailer now explain that no matching video is currently available instead of playing an unrelated sample.
- Ratings and reviews are saved in browser localStorage. Each title's reviews can be downloaded as CSV from its Details page.
- This is a front-end assignment demonstration; no accounts, messages or reviews are sent to a server.


Holly Roller collection: open holly-roller.html from the VROOM navigation. It contains the seven YouTube video links supplied by the project owner, embedded from their original YouTube pages. Video titles and orientation are left unlabelled until reviewed.


## Current launcher build
This package launches on port 5517. If port 5517 is already occupied, the launcher stops instead of silently opening an older VROOM copy. The Holly Roller page contains the seven YouTube embeds supplied by the project owner.


## Holly Roller creator collection
The seven user-supplied YouTube links are stored in `creator-videos.json`. They appear in Browse alongside the existing catalogue and in the Home page Music row. The separate Holly Roller page has been removed. The original 14-title catalogue and its 4/6/2/2 assignment totals are unchanged.
