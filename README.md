# ngvoicu-site

Personal site for **ngvoicu.dev**: Gabriel Voicu, software engineer. The home page, his work, consulting (two fixed-price offers, a coding-agent setup and a workshop, then the talks), an About page,
the writing (articles, the Rust guide and the guide *Becoming an AI Native Company*) and the videos (an index, and a page for each video).

Static, hand-written HTML with inline CSS and a little vanilla JavaScript, no build step,
the same stack as the sibling `kluris-site`, `specmint-site` and `consensflow-site` repos.
Every page is its own folder with an `index.html`, and beside it its markdown version, `index.html.md`, written from
the page by `scripts/markdown.py` (run by hand, its output committed: see SEO).

## Structure

| Path | Page |
|---|---|
| `/` | Home, in this order: the intro (the lead and his watercolour portrait, with the shore band along the bottom); Work (Enterprise work, his own company and Open source, in three columns; Open source lists his three tools, then the providers.dev family as a list of its own under its name, its three tools and its benchmark, Team vs Solo: six tools and the benchmark, what he offers today, so the deprecated Pools for CLIProxyAPI is not in it); what colleagues say (three quotes); Consulting (the text beside the workshop painting, two sentences on the fixed-price offers linking `/consulting/#agent-setup` and `/consulting/#workshop`, each with its price, and a button to `/consulting/`); Writing (the six newest pieces, newest first, in one dated list: a date column, one title link per row, a quiet note after a title whose subject has moved on, such as "deprecated, now part of Provimux as virtual models", then an "All articles" link); Videos (built the same way: the three videos, newest first, each linking to its own page under `/videos/`, then an "All videos" link) |
| `/work/` | Work: Enterprise work (AI agents and application security, five items and "Earlier work"), ZeeSpire (Atlas, Burn The Burnout, InYourMind, and the talks and consulting), and the six open-source tools: Specmint, Kluris and ConsensFlow, then "The providers.dev family" (providers.dev, Provimux, pi-cache-keeper, and last its benchmark, Team vs Solo, beside the six as his open work: he builds the tests and publishes the method and the results; it has no public repository, so its item links its site only, and says only what that site says) with a heading and an intro of its own; last, behind a hairline, Pools for CLIProxyAPI, deprecated and archived: a note at the top of its text says so and that what it did is now part of Provimux as virtual models, with links to the Provimux item and to Virtual models on provimux.providers.dev; it has no download link. It is in no other list: not on the home page and not in the footer. Every item but "Earlier work" has a watercolour painting |
| `/consulting/` | Consulting: "Fixed-price offers", the two offers side by side (the coding-agent setup, `#agent-setup`, €1,000 + VAT, and the workshop "Running coding agents without bill shock", `#workshop`, €1,500 + VAT), with one line under them linking Provimux's own support plans; "What they rest on" (`#proof`: our measured session as bars, then providers.dev, pi-cache-keeper and Provimux); "Talks and consulting" (`#talks`), then the Enhanced Forge Flow |
| `/about/` | About: his portrait, the timeline, teaching and mentoring (with a watercolour painting), what colleagues say (nine quotes) and skills |
| `/articles/` | Writing: the archive, grouped as guides, building with AI agents, and the Java and Spring archive. Articles only: no videos section |
| `/articles/<slug>/` | The 20 articles, one folder each, images in the article's own `images/` |
| `/articles/rust-for-java-developers/` | The Rust guide: 17 chapters with diagrams, 4 labs and a printable cheat sheet, in the article template |
| `/becoming-an-ai-native-company/` | The AI-native guide |
| `/videos/` | Videos: an index in the Writing page's rows (a date column, the title linking to the video's page, one line about it), in two groups, "My tools" (Kluris, Specmint) and "ConsensFlow, back when it was a plugin" (one video, with a note that it shows the plugin, not today's app), then "Java screencasts": six series from 2016 and 2017, each linking its article and its YouTube playlist, and a link to all the playlists. No embeds and no `VideoObject` on it |
| `/videos/kluris-shared-memory/` | Video page: Kluris, one shared memory for your AI agents (3:13, 16 July 2026) |
| `/videos/specmint-ai-coding-specs/` | Video page: Specmint, AI coding specs that survive the session (3:03, 14 July 2026) |
| `/videos/consensflow-second-opinion/` | Video page: ConsensFlow as the earlier Claude Code plugin and Pi extension (3:26, 21 July 2026), with its history note |
| `/404.html` | Not found (`noindex`, not in the sitemap) |
| `<page>/index.html.md` | The markdown version of each page in the sitemap, written by `scripts/markdown.py` (see SEO) |
| `/llms.txt` | The site for AI agents, in the llms.txt format: who he is, every page in the sitemap with a link to its markdown version, the open-source tools' sites (see SEO) |
| `scripts/markdown.py` | Writes and checks the markdown versions (Python 3, standard library only) |
| `scripts/terms.sh` | Checks for retired Provimux terms, retired protocol/API paths and deleted doc links across the site, including a self-test of its patterns |
| `.github/workflows/check.yml` | Read-only GitHub Actions workflow running `scripts/markdown.py --check` and `scripts/terms.sh` on push and pull request |
| `design/` | Source artwork and options, not linked, not indexed |

Assets: `fonts/` (the font files and their licences), `images/brand/` (the header's ink stamp, the footer's
full-name sign-off, the product logos and tiles, and the four social cards), `images/me/` (his portrait), `images/sea/`
(the shore), `images/consulting/`, `images/work/` and `images/about/` (the watercolour paintings), `videos/thumbs/`,
and at the root `favicon.ico`, `favicon-32.png`, `favicon-192.png`, `apple-touch-icon.png`, `sitemap.xml`,
`robots.txt`, `llms.txt`, `CNAME`, an empty `.nojekyll` and the IndexNow key file `c8042e3ed731c8d3cbcfb6f0514455d5.txt`
(see SEO, Deploy and Deploying).

## Design

White paper, a green-black ink and a bottle-green pen, with his handwritten "GV" ink stamp as the logo.

- **Light only.** `color-scheme: light` and no `prefers-color-scheme` rule anywhere: the site looks the same when
  the system is in dark mode. Tokens: page `#FFFFFF`, panel `#F1F7F4`, text `#1D2A28`, quiet `#52615D`,
  rule `#D5E0DC`, accent `#0B6B5D` (links, buttons, focus ring, the current menu item), and a sunny yellow
  `#F2C230` used only as decoration (the name's underline, quote strokes, selection).
- **Type.** Figtree for all text and JetBrains Mono for code, both OFL and self-hosted in `fonts/` as `woff2`
  split by Unicode range, so a face downloads only when a page uses its characters; `figtree-latin.woff2` is
  preloaded. Code has ligatures off, so `->` shows as typed. No third-party font or script requests.
- **Widths.** Text has no measure of its own: it fills the column it sits in. In a section (`.sec-grid`) the name hangs
  in a 12 rem left column from 64 em and the body fills the rest of the wrap (72 rem), up to the wrap's right edge, the
  same edge as the home page's quotes grid; paragraphs, intros and every list run to that edge. Only the
  home hero's lead keeps its own width (36 rem); buttons, logos and tiles keep their
  sizes. The lines are long (about 110 characters at 1440 px), so section bodies and article bodies are set with a line
  height of 1.7 instead of the base 1.6. Two layouts are narrower on purpose, both on the three equal columns and 2.5 rem
  gap of the home quotes. *Text beside a painting:* the home Consulting section, the `/work/` items and About's "Teaching
  and mentoring" put their text in columns 1 and 2 and a watercolour painting in column 3 from 48 em (about 70 characters
  a line at 1440 px, a text column about 595 px wide); below 48 em the painting stacks, at most 20 rem wide and
  left-aligned, after the button on the home page and under the heading on `/work/` and About. On `/work/`, "Earlier
  work" has no painting but keeps the same two columns for its text, and the section intros (`.sec-intro`) still run the
  full width. *The home Work section:* its three groups (Enterprise work, his own company, Open source) are
  three equal columns from 64 em, two from 48 em, and stacked, with a rule between them, below that; where the browser
  has subgrid, each group's heading, one-line description and list start on shared lines. Open source's list ends with the
  providers.dev family: one more item holding its small name and a list of its own, on the same left edge.
- **Logo.** The S4 ink stamp: a round rubber stamp in bottle green, with a bold outer ring, a thin inner ring and a
  bold handwritten "GV" in the middle. `images/brand/gv-stamp-mask.png` (256 × 256) is its alpha as a mask, black on
  clear, and the header paints it in the accent green with CSS (`mask` over `background: var(--accent)`). The favicons are
  not the stamp: they are his portrait (see Favicons). Two of the social cards carry the stamp, the AI-native guide's and
  the video index's, small and inside the card's centre square; the site card and the Rust guide's carry his portrait
  instead and no stamp. The small "AI-native talks
  and consulting" tile carries it too, `images/brand/talks-tile-{36,72}.webp` (the stamp in `#0B6B5D` on white, 78% of the tile; the 36 px one
  drops the thin inner ring, which would smear at that size). The two fixed-price offers have a tile each, drawn in the same green, in
  round-capped 3 px strokes, on white: `images/brand/setup-tile.svg` (two sliders, for the coding-agent setup) and
  `images/brand/workshop-tile.svg` (a board on its stand, for the workshop). The stamp's source is
  `design/logo-v5/S4-ink-stamp.png`. The footer's contact column opens with his full-name signature,
  `images/brand/signature-full-mask.png` and `@2x` (288 × 81 and 576 × 162), a mask trimmed from his drawing, painted in
  ink and linking home.
- **Portrait.** An ink-and-watercolour portrait of him (the P2 drawing, head and shoulders, dark grey shirt, a loose yellow
  wash behind his head), painted on white paper that is cut out to transparent: `images/me/gabriel-portrait-{128,288,400,584,800}.webp`
  (RGBA, square, trimmed to the painting with a small margin; the 128 serves the article byline, the 288, 400, 584 and
  800 serve the home hero and About, the 800 for the home hero on a 2x screen). It has no circle, disc, border or hairline
  (the favicons are the one round crop of it, see Favicons): its own ragged paint edges, soft where the wash
  fades into the paper, are the frame, so it sits straight on the page and over the home shore. Keep it that way, with no
  `border-radius`, clip or `box-shadow` on it. On home, from 48em, it is drawn 120% of its box and centred on it (the box, the
  grid and the text column are unchanged; it spills into the column gap and the gutter), so his head is as big as it was in the
  old round crop. The face, shirt and highlights are opaque; only the outer paint edge is
  partly transparent. The social cards `images/brand/og-site.png` and `og-rust-guide.png` carry the same cut-out on the card's white. Its source is `design/portrait-v2/P2-ink-watercolor.png` (1254 × 1254).
- **Favicons.** His portrait, cropped tight on the head (the top of the hair to just under the beard) and set on a round disc
  filled with the site's yellow `#F2C230`, transparent outside the disc, so the icon stays a circle on a light or a dark browser
  tab (a white disc dissolves into a light tab and leaves a bright rim on a dark one): `favicon.ico` (16, 32 and 48 px),
  `favicon-32.png` and `favicon-192.png`. Google Search asks for a square of at least 8 × 8 px and recommends one larger
  than 48 × 48, in a format it reads (BMP, GIF, ICO, PNG, JPEG, PPM or TIFF, not SVG), so the 192 is the one to offer it.
  `apple-touch-icon.png` (180 × 180) is the same head full bleed on the same
  yellow, opaque and square, because iOS rounds the corners itself and fills any transparency with black. There is no
  SVG icon: the portrait is a watercolour, not vector. Cropped from `images/me/gabriel-portrait-800.webp`. Every page
  links the four (`favicon.ico`, `favicon-192.png`, `favicon-32.png`, the apple-touch icon).
- **Shore.** A pencil-and-watercolour seashore, purely decorative (`alt=""`, still): a low, mirrored band along the bottom of the home hero, under the portrait and the buttons (its sand on the portrait's side, the water and foam towards the right, faded at its top, bottom and ends, hanging a little into the white above the next section), and a thin faded strip that opens every page's footer; `images/sea/pencil-shore-{800,1600}.webp` and `pencil-shore-strip-{1200,2400}.webp`.
- **Watercolour illustrations.** The home Consulting section (the workshop), every `/work/` item but "Earlier work" and About's "Teaching and mentoring"
  section carry an ink-and-watercolour illustration on white paper, with no frame, border or shadow (alt text describes the scene, with no company or
  place names). They are `images/consulting/workshop-{400,800,1200}.webp` (the workshop painting: the home Consulting section, and the `/work/` Talks item
  reuses the same files), `images/work/<name>-{400,800,1200}.webp` (the other 16 `/work/` items) and `images/about/mentoring-{400,800,1200}.webp`
  (4:3, lazy-loaded, with a `srcset` and `sizes` that match the rendered width), made from the 1600 × 1200 PNGs in `design/consulting/`,
  `design/work/` and `design/about/`. Their white margins melt into the page, so, like the portrait, they take no `border-radius`, clip or `box-shadow`.
  The painting sits in column 3 of the three-column grid, top-aligned with the text's first line (the heading on `/work/`): see Widths.
  Two articles open with a painting of their own, in the article's `images/` folder: "Pools for CLIProxyAPI" (`streams-{400,800,1200}.webp`)
  and the essay "What If $200 a Month Bought $14,000 of API Usage?" (`doors-{400,800,1200}.webp`), each with a 1200 × 900 JPEG of the same name
  for the article's structured data. The generator draws these 3:2 (1536 × 1024), so the source in `design/articles/` is the drawing on a
  4:3 white sheet, 1600 × 1200, like the others; the WebPs are Lanczos reductions of it at quality 82. In the page it is a plain `<figure>`
  that fills the text column, after the opening paragraphs and before the first `h2`.
- **Motto.** "Software Engineer since before AI. AI-Native Now." under the name in the header and under the signature in the footer, verbatim.
- **Product logos.** Pools for CLIProxyAPI (on `/work/` only), providers.dev, Provimux, pi-cache-keeper and Team vs Solo bring their own rounded tile and fill the
  tile's place (`.logo-tile.own`): `images/brand/{cpa-pools,providers-dev,provimux,pi-cache-keeper,team-vs-solo}-logo.svg`, the last four
  copied byte for byte from the products' own marks (the providers.dev, pi-cache-keeper and Team vs Solo favicons on providers.dev, and
  Provimux's `final/mark.svg` from its brand folder). Specmint, Kluris and ConsensFlow use their official artwork,
  `images/brand/{specmint,kluris,consensflow}-logo.webp`, on a small navy `#021720` tile so each keeps its colours.
  The Atlas, Burn The Burnout and InYourMind products (his own company's) have a square tile each, on its own light ground baked into the image
  (`images/brand/{atlas,burn-the-burnout,inyourmind}-tile-{36,72}.webp`), with a hairline round it so a white one reads on the page.
- **Social cards.** 1200 × 630 RGB PNGs under 300 KB, drawn with Pillow in the site's palette and Figtree, all in
  `images/brand/`: `og-site.png` (every page but the two guides, the essay with a card of its own, the video index and the
  video pages: the home page, Work, Consulting, About, the Writing index, 19 of the 20 articles and `/404.html`),
  `og-rust-guide.png` (the Rust guide), `og-ai-native-guide.png` (the AI-native guide), `og-videos-index.png` (the video
  index) and `og-api-plan.png` (the essay "What If $200 a Month Bought $14,000 of API Usage?"). Each video page uses its own
  thumbnail (`videos/thumbs/*.jpg`, 1280 × 720) as its social image. Their `og:image:alt` says what the card shows.
  - **An essay's own card** carries the essay's painting and its real title. `og-api-plan.png` is cut from
    `design/articles/api-plan-doors-raw.png` in two pieces, set apart so that neither crosses the centre square's edge: the
    four doors and the gauge inside the square, over the title (Figtree 750, 52 px, three centred lines), the yellow rule
    and "by Gabriel Voicu · ngvoicu.dev"; the developer with the card whole in the left band; the other cards' yellow wash
    in the right band. It was laid out as a 1200 × 630 HTML page with the site's own Figtree file and captured in a
    browser, then saved with each colour channel in steps of 8 (paper kept pure white), which brings the painting's grain
    under 300 KB.
  - **The layout rule.** Teams, WhatsApp, Slack's compact view and others crop a card to a square or near-square round its
    centre, so everything that must be seen sits inside the centre square, 630 × 630, x 285 to 915: the portrait, the words,
    the rule under the title and the stamp where a card has one. Nothing is cut at x 285 or at x 915: no text and no stamp
    crosses either line, and the text keeps a margin inside them. The outer bands hold only things that still look whole
    when cut off: white paper and the yellow wash, which is the wash behind his portrait spread out to the two sides. The
    card also has to look composed in the full 1.91:1 view that LinkedIn, X, Slack's large preview and iMessage show.
  - **New file name when a card changes.** Chat apps and LinkedIn cache a preview by its image URL, so a redrawn card
    under its old name would keep showing the old one for anyone who pastes the link again.

### One shell

Every page carries the same shell inline, copied rather than linked: the fonts, the tokens, the base styles, the
header (the stamp, name, and the menu Work, Writing, Videos, Consulting, About, each its own page) and the footer. The footer opens
with the shore strip; its first column is the contact block (`id="contact"`): his full-name signature linking home, the
motto, the email and the phone. Then come the Pages, Open source and Elsewhere (GitHub, LinkedIn, YouTube, Medium)
lists. There is no contact section in `<main>` and no contact page. The reference is **SHELL v2**, `SITE-28-shell/SHELL.md` in the
`site-evidence` folder beside the sites; the home page is its source, byte for byte, and SHELL v2 says which
menu item each page marks as current. Inner pages add the title block (breadcrumb and `h1`, and the dateline on
articles and video pages). On every inner page, the articles and the AI-native guide included, it starts on the wrap's left edge, the
same x as the header's logo, the home page's name and the section names, at every width. On the menu pages (Work,
Consulting, About, Writing, Videos) nothing sits under the `h1`: no sub-header text and no row of links.
A line under the `h1` exists only on `/404.html` (its message) and on the two long guides (their subtitles).

### Article template

An article is `<div class="wrap post">` holding an `<article>` (title block, `div.body`, the author note) and a
"Keep reading" list. The title block starts on the wrap's left edge, with a rule under it across the wrap. From 64 em
`div.body` is the section pages' grid: a 12 rem left column, then the text column, which runs to the wrap's right edge.
Everything in the body (paragraphs, code blocks, tables, figures, `figure.wide` included, quotes, videos) fills the text
column; the "Contents" list, where an article has one, sits in the left column and stays in view while the body scrolls
past, and stops where the body ends, above the author note. Without Contents the left column stays empty, as it does
under a section name. The author note and Keep reading start on the text column. Below 64 em it is one column, in
source order. The AI-native guide uses the same template; its Contents stops at the Forge, which runs edge to edge
between its two bodies. Long URLs in running text wrap. Code blocks and tables scroll sideways inside their own
labelled box (a Tab stop with edge shadows); the page itself never scrolls sideways. Articles with six or more
sections open with a "Contents" heading and a plain list of links. The Rust guide uses the same template: its 17
chapters sit in one block beside Contents, which from 64 em is set a little smaller so the whole list fits in the window,
and marks the chapter you are reading. Its diagrams, its ownership stepper and its visibility explorer keep their own
colours (Java blue, Rust orange); everything around them uses the site's tokens.

The essay "What If $200 a Month Bought $14,000 of API Usage?" adds four things of its own to the template, in a block at the end
of its styles, for an opinion piece to borrow. Its first paragraph is a lead (`p.lead`, the home page's lead size). Its two claims
carry a yellow marker under the words (the site's yellow, as in a text selection): the bold thesis inside its sentence
(`strong.claim`), and the bold last line, a paragraph of its own set at the `h2` size (`p.closing`). The rule before the dated
closing line is a short one on the text's left edge, and that line is small and quiet (`p.colophon`). Its one table
(`div.tbl.doors`) sits on the panel colour and numbers its rows with a small arched door each, drawn in CSS; a door's colour
is the billing system behind it (yellow for the API account, green for the ChatGPT plan), which the cell beside it says in
words. Below 40 em a row of that table becomes two lines beside its door, the connection and then what pays for it, and the
header reads the same way; the table carries its ARIA roles in the markup because its parts are laid out as blocks there.

A video page (`/videos/<slug>/`) is the same template: the title block with the duration under the byline, then the
player (`div.ratio`, a `youtube-nocookie` iframe that loads at once), the video's own text, a "Watch on YouTube" link, the author note
and "Keep watching", the other two videos. The menu marks Videos as current. The page carries the video's `VideoObject`
(name, description, `thumbnailUrl`, `uploadDate` as YouTube gives it, duration, `embedUrl`, and the page's
`url`, with no `contentUrl`: see SEO) and its breadcrumb in JSON-LD, and its `og:image` is the thumbnail. That `VideoObject` is the only one on the
site for the video: an article that embeds the same video carries none of its own.

### Enhanced Forge Flow

On `/consulting/` (`#forge-flow`) and in the guide: the ten-step delivery loop from the *Becoming an AI Native
Company* deck, with Kluris and Specmint under *Write Spec*, ConsensFlow with example reviewer models under both
review gates, and Kluris under *Update Memory*. It is one `<ol>` on a CSS grid with drawn arrows, so a screen reader
hears only the ordered list: a vertical list below 43.75 em, two rows of five from 43.75 em, one row of ten from
90 em. Its panel runs edge to edge.

### The offers on `/consulting/`, their prices and what they rest on

"Fixed-price offers" puts the two offers on two equal columns and the home quotes' 2.5 rem gap from 48 em; below that they
stack, with a hairline between them. Each opens with its head (`.offer-head`): its tile and name, its price, one lead line
(`.offer-lead`) and its email button, with "Email only" and the address beside it in the quiet colour. Under a hairline come
its terms (`.offer-body`), each a bold run-in name and a sentence or a list. Where the browser has subgrid the two heads share
one row, so the two hairlines and the terms start on the same line. The price (`.price`) is the figure large, over the home
page's yellow hand-drawn underline (the same SVG as under the name), with "+ VAT" and its term beside it in the quiet colour
and a hidden "Price:" before it for screen readers and the markdown version. The two prices are the only figures on the site
set that large. The workshop's column ends with the workshop painting (no frame, at most 20 rem wide below 48 em). Under the
two offers, one quiet line links Provimux's support plans and says nothing more about them: they live on Provimux's site.

An offer says only what the owner has decided: who it is for, what he does, where the keys stay, how long it takes, what is
included afterwards and the price. No client names, no testimonials, no refund or saving promises. Contact is by email only.

"What they rest on" opens with our measurement as a figure (`.measure`): five costs of one session as bars on **one scale**
($5.14 is the full width, each bar's `--v` is its cost divided by 5.13787), so a bar's length is its dollars. A hollow bar is
the cost without pi-cache-keeper, a solid green one the cost with it; the figure stands at the bar's end, and a note under each
name says whether it was measured or computed. From 48 em a row is the home quotes' three columns: the name and note in the
first, the bar across the other two. The figures, their wording and the footnote come from pi-cache-keeper's
[`docs/reference.md#measured-costs`](https://github.com/ngvoicu/pi-cache-keeper/blob/main/docs/reference.md#measured-costs), which the figure links: when that section changes, this figure changes with it, the
`--v` values included. Under it, "My open-source work": his three tools on the home quotes' three equal columns from 64 em,
each with its own tile, its name and two or three lines. What it says of a tool comes from that tool's README or site:
released or measured facts only, and a measurement that is someone else's is credited to them.

"Talks and consulting" is one lead line, the text and its actions on the full column, with no price.

### Motion

Almost none. Links and buttons answer the pointer with colour only. The only animations are the Forge trace on
`/consulting/` and in the guide, and the Rust guide's five moving diagrams (each plays once, for about five seconds);
each runs only when its Play button is pressed.
Without JavaScript, or with `prefers-reduced-motion: reduce`, the Play buttons are hidden, nothing moves and every
page shows everything.

### Contacts

The email (`office@ngvoicu.dev`) and the phone are in every page's footer, in the contact column (`#contact`).
Every `mailto:` link is wrapped in `<!--email_off-->…<!--/email_off-->` so Cloudflare's email
obfuscation leaves it alone. Cloudflare also rewrites text that only looks like an address, such as the `git@github.com`
in a `git clone` line, into "[email protected]" and adds a script of its own: wrap that in the same markers. After a
deploy, run the check over every page in the sitemap, not only the home page (see Deploying): it must print `0` for each.

## Anchors that other sites link to

Keep `id="agent-setup"` and `id="workshop"` on `/consulting/`: the home page and `/work/` link to them. Keep
`id="llm-cost-audit"` there too. The audit is gone, but the providers.dev sites and some READMEs still link
`https://ngvoicu.dev/consulting/#llm-cost-audit`, so an empty mark with that id sits at the top of the setup offer, and a
line of script then shows `#agent-setup` in the address bar. `#talks`, `#offer` and `#forge-flow` also still resolve. Keep `id="consulting"` on the home page: the product READMEs and sites link to
`https://ngvoicu.dev/#consulting`, which lands on its short consulting section (the menu goes to `/consulting/`). `#open-source`, `#specmint`, `#kluris`, `#consensflow`
and `#work` also still resolve; the home page and `/work/` also carry `#providers-dev`, `#provimux` and `#pi-cache-keeper`. `videos/thumbs/specmint.jpg` and `videos/thumbs/kluris.jpg`
are hotlinked by the sibling sites (and are the video pages' social images): keep their names and bytes.

## SEO

Every rule here applies to every indexable page, so a new page starts from a page that already follows them.

- **Sitemap.** `sitemap.xml` lists each indexable page once, with a `<lastmod>` on every URL (`YYYY-MM-DD`). Bump a page's
  `lastmod` when its own text, title, description, alt texts, structured data or in-body links change; leave it for a
  style or copyright tweak and for an edit to the shell alone (header, menu, footer), because Google only uses a
  `lastmod` that is consistently accurate. No `<changefreq>` and no `<priority>`: Google ignores both. `/404.html`,
  `design/` and the IndexNow key file are not in it.
- **robots.txt and content signals.** `robots.txt` has one group, `User-agent: *`, for every crawler alike: it allows
  everything except `/design/` (unlinked source artwork) and names the sitemap. It carries the owner's content signals,
  `Content-Signal: search=yes, ai-input=yes, ai-train=yes`, under the Cloudflare Content Signals Policy's own preamble:
  search engines, AI assistants reading a page to answer, and training on the content are all allowed. Nothing may say
  otherwise: no group that blocks a named crawler (GPTBot, ClaudeBot, CCBot, Google-Extended or any other), no `noai`
  or `nosnippet` meta, no `X-Robots-Tag`, and any Cloudflare setting (managed robots.txt, AI crawler blocking) has to
  agree with this file. Pages carry `robots` = `index, follow, max-image-preview:large, max-snippet:-1`.
- **Titles and descriptions.** A `<title>` is at most 60 characters. A `meta name="description"` is 140–160 characters,
  and `og:description` and `twitter:description` carry the same text.
- **Dates.** `datePublished` is the date a piece was first published anywhere, Medium included, not the day it reached
  this site. `dateModified` changes only when the words change.
- **The offers' structured data.** `/consulting/` carries three `Service` nodes: the consulting as a whole (`#service`),
  the coding-agent setup (`#agent-setup`) and the workshop (`#workshop`). Each of the last two has an `Offer` (`price` `1000`
  and `1500`, `priceCurrency` `EUR`, and a `priceSpecification` with `valueAddedTaxIncluded` `false`: the prices are before
  VAT, and the page says "+ VAT"). When a price changes, it changes there, in the text, on the home page and in the
  descriptions.
- **Structured data.** One `Person` (`"@id": "https://ngvoicu.dev/#person"`), defined in full and identically on the home
  page and About. Every other block (articles, videos, breadcrumbs) refers to it by `@id` and does not repeat it. Never
  `LocalBusiness` or `ProfessionalService`, and no `address`, `geo` or `areaServed`.
- **`/work/`'s open-source list.** Beside its `CollectionPage`, `/work/` carries an `ItemList` (`#open-source`) of the
  six open-source tools, each a `SoftwareSourceCode` with the `@id` of its anchor on the page (`/work/#specmint` …),
  its site, its repository where the page links one, and the `#person` as `author` where the page says he wrote it, or
  as `maintainer` where it is another's project he carries on (Provimux, `isBasedOn` CLIProxyAPI); a tool of his own
  built on another's keeps him as `author` with `isBasedOn` its origin (pi-cache-keeper on pi-cached-compaction). Names and links only: no description, rating, offer or `founder`. When an item is added,
  renamed or removed on the page, the list changes with it. Team vs Solo is the list's seventh item, in the same form
  (`/work/#team-vs-solo`: name, site, the `#person` as `author`) but as a `CreativeWork`, because it has no public
  repository. If one is published, it becomes a `SoftwareSourceCode` with its `codeRepository`.
- **`VideoObject`.** `name`, `description`, `thumbnailUrl`, `uploadDate` exactly as YouTube gives it (a timezone-aware
  date-time), `duration`, `embedUrl` and the page's `url`. No `contentUrl`: Google says it must be the video file, and a
  watch page is not one.
- **Markdown versions, for AI agents.** Every page in the sitemap has its markdown version beside it,
  `<page>/index.html.md` (`/index.html.md` for the home page), as the llms.txt format proposes. It says what the page
  shows on a phone without JavaScript, from its `<main>` (so the Rust guide's diagrams come as their text versions):
  headings, paragraphs, lists, quotes, tables (a cell spanning some columns repeated in each, a group row spanning
  the whole table written once), code blocks line for line without the line numbers, images with their alt text, a
  YouTube player as a link to the video, every link and image as an absolute URL; the breadcrumb, Contents, Keep
  reading, buttons and drawn SVG are left out. Its front matter holds the page's `title`, `description`, `canonical`
  URL, `author` and dates. Each page announces its version in the head, right after the canonical, with
  `<link rel="alternate" type="text/markdown" href="<page>index.html.md">` and `<link rel="describedby" href="/llms.txt">`
  (not `/404.html`). The versions are not in the sitemap: the HTML pages are what ranks. GitHub Pages serves them as
  `text/markdown`; it cannot send a canonical `Link` header for them (only Cloudflare could).
  **Keeping them in step:** after editing any page, run `python3 scripts/markdown.py` (it rewrites the versions
  and deletes one whose page left the sitemap) and commit what it writes. Before pushing,
  `python3 scripts/markdown.py --check` must exit 0: it fails on a version that is missing, out of step with its page or
  left over, on a page without its two `<link>`s, and on an llms.txt that misses a sitemap page or lists one that is not there.
  `--check` only compares the script with its own output: **after changing the script itself**, check the result against
  the pages from outside it, in a browser (headings, every code block line by line, every table cell, every link and
  image, the words in order, the front matter against the head, no file without a page), and compile the Rust guide's
  whole programs (`fn main`) from the markdown; the stepper's program must print "Gabriel" twice.
- **llms.txt.** `/llms.txt` introduces the site to AI agents in the llms.txt format: the H1 and summary (from the home
  page's lead), the contact, then the main pages, the open-source tools (linking their own sites, each line from that
  site's own description; Team vs Solo among them, linking its site, since it has no public repository), the two guides, the AI articles, the videos, and the Java and Spring archive under
  `## Optional`. Each ngvoicu.dev line links the page's markdown version, with the page's `h1` and its meta
  description, word for word. When a page is added, removed, retitled or gets a new description, llms.txt changes
  with it (`--check` fails until it lists exactly the sitemap's pages). No `llms-full.txt`.
- **IndexNow.** The key file at the root, `c8042e3ed731c8d3cbcfb6f0514455d5.txt`, holds exactly the key and nothing else (no
  newline). The key is public by design. It lets Bing, Yandex, Naver, Seznam and Yep take the URLs you send them, and the
  list is shared between them. **Google does not use IndexNow:** for Google the sitemap and Search Console are the way.
  How to send URLs is under Deploying.

## Preview locally

```bash
python3 -m http.server 4173 --bind 127.0.0.1
# open http://127.0.0.1:4173/
```

Run it from this folder (or add `--directory` with its path). Pages use root-relative paths (`/fonts/…`,
`/images/…`), so open the site through the server, not as files.

## Deploy

GitHub Pages with a custom domain (`CNAME` → ngvoicu.dev). Push `main` to deploy.
DNS: apex A records to GitHub Pages IPs (185.199.108–111.153) or ALIAS/ANAME to
`ngvoicu.github.io`.
GitHub can't enforce HTTPS here: it holds no certificate for the domain. Cloudflare redirects http to https
with "Always Use HTTPS", and .dev is HSTS-preloaded in browsers.

The empty `.nojekyll` at the root stays. Without it Pages runs Jekyll over the repo, which renders `design/README.md` as a
themed page at `/design/` and publishes a theme stylesheet at `/assets/css/style.css`. With it Pages serves the files as
they are. Nothing here uses Jekyll: no Liquid tags, no `_config.yml`, no folder or file that starts with `_`, and no
front matter in any page (the markdown versions open with front matter for agents, which Pages, with Jekyll off,
serves as written). The raw `README.md` files and the `design/` files are still public by direct URL.

## Deploying (read this — Pages builds get stuck)

Before pushing, `python3 scripts/markdown.py --check` and `bash scripts/terms.sh` must exit 0 (see SEO, Markdown versions).

Push `main` to `upstream` (GitHub) and Pages builds automatically, but builds **regularly hang in `"building"`**. After every push:

```bash
gh api repos/ngvoicu/ngvoicu-site/pages/builds/latest --jq .status   # expect "built" within ~1 min
gh api -X POST repos/ngvoicu/ngvoicu-site/pages/builds               # re-queue if it sits in "building"
```

Then confirm the change is actually live: `curl -s https://ngvoicu.dev/ | grep '<something-from-your-change>'`.
Where a page changed, its markdown version should be live too, as markdown, and the page itself still HTML:

```bash
curl -sI https://ngvoicu.dev/work/index.html.md | grep -i content-type   # text/markdown
curl -s https://ngvoicu.dev/work/ | head -c 15                          # <!DOCTYPE html>
```

Then check Cloudflare's email obfuscation on every page in the sitemap and on its markdown version. Every line must
start with `0`:

```bash
curl -s https://ngvoicu.dev/sitemap.xml | sed -n 's|.*<loc>\(.*\)</loc>.*|\1|p' | while read -r u; do
  for v in "$u" "${u}index.html.md"; do
    printf '%s  %s\n' "$(curl -s "$v" | grep -c 'cdn-cgi/l/email-protection\|\[email.protected\]')" "$v"
  done
done
```

Then tell IndexNow what changed, once the key file answers with the key
(`curl -s https://ngvoicu.dev/c8042e3ed731c8d3cbcfb6f0514455d5.txt`). The first time, send every URL in the sitemap in one
request, so the engines learn the whole site. After that send **only the URLs whose page changed in this deploy**, with the
trailing slash exactly as in the sitemap:

```bash
curl -sS -X POST https://api.indexnow.org/indexnow -H 'Content-Type: application/json; charset=utf-8' -w '\nHTTP %{http_code}\n' -d '{
  "host": "ngvoicu.dev",
  "key": "c8042e3ed731c8d3cbcfb6f0514455d5",
  "keyLocation": "https://ngvoicu.dev/c8042e3ed731c8d3cbcfb6f0514455d5.txt",
  "urlList": ["https://ngvoicu.dev/work/", "https://ngvoicu.dev/articles/"]
}'
```

Expect `200` or `202`, which only means "received". `host` is `ngvoicu.dev`, never `www`. Do not resubmit unchanged URLs.
Google does not read IndexNow: request a recrawl there from Search Console.
