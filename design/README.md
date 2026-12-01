# design

The source artwork behind the site's look, and the options that were tried along the way. The site itself serves
smaller files made from these. Nothing here is linked from a page or listed in the sitemap.

A file ending in `-raw.png` is the untouched output of the image generator; the file with the same name and no `-raw`
is that picture after cleaning up. For the watercolour paintings in `consulting/`, `work/` and `about/` that means a
pure-white border and an exact 1600 × 1200 (the raw files are 1448 × 1086). The two in `articles/` are drawn 3:2 (1536 × 1024) and set on the same 4:3 sheet.

## Status

| Status | Meaning |
|---|---|
| **In use** | The site is built from it today. |
| **Earlier choice** | Was the pick at one point; replaced by a later one. |
| **Not chosen** | An option that was compared and not picked. |
| **Rejected** | Dropped early, before the options were compared. |
| **Raw** | The untouched generator output of the file named beside it. |

## Files

| File | Status | What it is |
|---|---|---|
| `logo-v5/S4-ink-stamp.png` | **In use** | The logo: a round green ink stamp with a bold outer ring, a thin inner ring and a handwritten "GV". Source of the header mark (`images/brand/gv-stamp-mask.png`), the stamp on the social cards `images/brand/og-ai-native-guide.png` and `images/brand/og-videos-index.png`, and the talks tile (`images/brand/talks-tile-36.webp`, `talks-tile-72.webp`). The favicons are not made from it any more: they come from the portrait. |
| `logo-v4/L1-full-signature.png` | **In use** | His full-name signature, "Gabriel Voicu" with a swash. Source of the footer sign-off (`images/brand/signature-full-mask.png` and `@2x`). |
| `portrait-v2/P2-ink-watercolor.png` | **In use** | The portrait: ink and watercolour, head and shoulders, with a yellow wash behind the head. Source of `images/me/gabriel-portrait-{288,400,584,800}.webp`, of the favicons made from them (`favicon.ico`, `favicon-32.png`, `favicon-192.png`, `apple-touch-icon.png`: his head on a yellow disc) and of the portrait and the yellow wash on the social cards `images/brand/og-site.png` and `og-rust-guide.png` (the wash alone on `og-ai-native-guide.png` and `og-videos-index.png`). |
| `sea/pencil-shore.png` | **In use** | The pencil-and-watercolour seashore. Source of the home hero (`images/sea/pencil-shore-800.webp`, `-1600.webp`) and the strip above every footer (`pencil-shore-strip-1200.webp`, `-2400.webp`). |
| `articles/cliproxyapi-pools-streams.png` | **In use** | Five small streams in different colours run down from separate springs and meet in one calm green pool; ink and watercolour on white, 1600 × 1200. Source of `articles/cliproxyapi-model-pools/images/streams-{400,800,1200}.webp` and `streams.jpg`, the opening picture of "Pools for CLIProxyAPI". |
| `articles/cliproxyapi-pools-streams-raw.png` | Raw | The untouched generator output (1536 × 1024) of the file above. |
| `articles/api-plan-doors.png` | **In use** | A developer with a shoulder bag holds up one small green card before four doors (a chat bubble, a terminal prompt, curly braces, a small robot peeking out), each with the same keyhole glowing green, under one round gauge; ink and watercolour on white, 1600 × 1200, the 3:2 drawing centred on the sheet. Source of `articles/what-if-200-a-month-bought-14000-of-api-usage/images/doors-{400,800,1200}.webp` and `doors.jpg`, the opening picture of "What If $200 a Month Bought $14,000 of API Usage?". |
| `articles/api-plan-doors-raw.png` | Raw | The untouched generator output (1536 × 1024) of the file above. Also the source of the picture on that essay's social card, `images/brand/og-api-plan.png`. |
| `consulting/workshop-watercolor.png` | **In use** | The workshop painting, 1600 × 1200 on white: Gabriel at a whiteboard, running a workshop for a small team of developers. Source of `images/consulting/workshop-{400,800,1200}.webp`, on the home Consulting section and on `/work/#talks`. |
| `work/remediation-agents.png` | **In use** | A list of warnings goes to two small robots that patch a page of code, which then passes through a pipeline to a green check mark. Source of `images/work/remediation-agents-{400,800,1200}.webp`, on `/work/#remediation-agents`. |
| `work/security-sdk.png` | **In use** | A tangle of separate gatekeeper boxes fades away behind a tidy grid of six services, each with the same small shield and lock inside. Source of `images/work/security-sdk-{400,800,1200}.webp`, on `/work/#security`. |
| `work/platform-agents.png` | **In use** | A person at a laptop asks a question in a speech bubble; a coordinator robot passes it to three worker robots, each plugged into a different service. Source of `images/work/platform-agents-{400,800,1200}.webp`, on `/work/#platform-agents`. |
| `work/ai-native.png` | **In use** | Four colleagues around a table with laptops and a shared checklist, helped by two small robots. Source of `images/work/ai-native-{400,800,1200}.webp`, on `/work/#ai-native`. |
| `work/modernization.png` | **In use** | A tangle of old wiring fades out behind three clean service blocks that send small packages to a sensor, a box-like device and a screen. Source of `images/work/modernization-{400,800,1200}.webp`, on `/work/#modernization`. |
| `work/atlas.png` | **In use** | Three documents pulled from a stack of papers feed the answer in a chat window. Source of `images/work/atlas-{400,800,1200}.webp`, on `/work/#atlas`. |
| `work/burn-the-burnout.png` | **In use** | A short check-in form beside a gauge running from yellow to green, with a rising trend line and a potted plant. Source of `images/work/burn-the-burnout-{400,800,1200}.webp`, on `/work/#burn-the-burnout`. |
| `work/inyourmind.png` | **In use** | A comfortable armchair beside a simple web page with a contact form, and an envelope flying out of it. Source of `images/work/inyourmind-{400,800,1200}.webp`, on `/work/#inyourmind`. |
| `work/specmint.png` | **In use** | Two hands pass a checklist document from one terminal window to another, like a baton. Source of `images/work/specmint-{400,800,1200}.webp`, on `/work/#specmint`. |
| `work/kluris.png` | **In use** | A brain drawn as linked note cards, with three robot terminals reading from it and a person ticking a new note with a check mark. Source of `images/work/kluris-{400,800,1200}.webp`, on `/work/#kluris`. |
| `work/cpa-pools.png` | **In use** | Five windows, each holding a key, send lines into one round green pool, and one line runs on to a laptop where a robot works; a person guides the last line in. Generated with `work/kluris.png` as a style reference. Source of `images/work/cpa-pools-{400,800,1200}.webp`, on `/work/#cpa-pools`. |
| `work/cpa-pools-raw.png` | Raw | The untouched generator output (1448 × 1086) of the file above. |
| `work/consensflow.png` | **In use** | A person at a board of task cards, handing cards to three terminal windows: a coding robot, a reviewer with a magnifier and a tester with a check mark. Source of `images/work/consensflow-{400,800,1200}.webp`, on `/work/#consensflow`. |
| `work/providers-dev.png` | **In use** | A ledger of model cards in rows, fed by four windows; a robot times an hourglass with a stopwatch, and a person with a magnifying glass looks at two pinned notes with a small warning triangle between them. Generated with `work/kluris.png`, `work/cpa-pools.png` and `work/consensflow.png` as style references. Source of `images/work/providers-dev-{400,800,1200}.webp`, on `/work/#providers-dev`. |
| `work/provimux.png` | **In use** | Three robot terminals and a person at a laptop, each holding the same golden key, send lines into one stone archway with a key in its lock; lines run on to six windows holding keys and ID badges, and a small tag flies back from the second. Generated with the same three style references. Source of `images/work/provimux-{400,800,1200}.webp`, on `/work/#provimux`. |
| `work/pi-cache-keeper.png` | **In use** | A long scroll from a robot's terminal runs through a glowing amber jar of rolled pages, and robot hands fold its end into one short card; an hourglass runs low, a small robot tends the flame under the jar, and a person walks off with a coffee mug. Generated with the same three style references. Source of `images/work/pi-cache-keeper-{400,800,1200}.webp`, on `/work/#pi-cache-keeper`. |
| `work/team-vs-solo.png` | **In use** | One robot alone at its laptop, and a chief robot handing cards to three worker robots, build the same flywheel machine from one pinned plan; a box of hidden checks, a stopwatch and a price tag hang above, and a person compares the two finished machines. Source of `images/work/team-vs-solo-{400,800,1200}.webp`, on `/work/#team-vs-solo`. |
| `about/mentoring-watercolor.png` | **In use** | Gabriel pairing with a younger colleague at one laptop, pointing at the screen while the colleague types, with a mug and a stack of notes beside them. Source of `images/about/mentoring-{400,800,1200}.webp`, in About's "Teaching and mentoring". |
| `logo-v5/S4-ink-stamp-raw.png` | Raw | Of `S4-ink-stamp.png`. |
| `logo-v4/L1-full-signature-raw.png` | Raw | Of `L1-full-signature.png`. |
| `consulting/workshop-watercolor-raw.png` | Raw | Of `workshop-watercolor.png`. |
| `work/remediation-agents-raw.png` | Raw | Of `remediation-agents.png`. |
| `work/security-sdk-raw.png` | Raw | Of `security-sdk.png`. |
| `work/platform-agents-raw.png` | Raw | Of `platform-agents.png`. |
| `work/ai-native-raw.png` | Raw | Of `ai-native.png`. |
| `work/modernization-raw.png` | Raw | Of `modernization.png`. |
| `work/atlas-raw.png` | Raw | Of `atlas.png`. |
| `work/burn-the-burnout-raw.png` | Raw | Of `burn-the-burnout.png`. |
| `work/inyourmind-raw.png` | Raw | Of `inyourmind.png`. |
| `work/specmint-raw.png` | Raw | Of `specmint.png`. |
| `work/kluris-raw.png` | Raw | Of `kluris.png`. |
| `work/consensflow-raw.png` | Raw | Of `consensflow.png`. |
| `work/providers-dev-raw.png` | Raw | The untouched generator output (1448 × 1086) of `providers-dev.png`. |
| `work/provimux-raw.png` | Raw | The untouched generator output (1448 × 1086) of `provimux.png`. |
| `work/pi-cache-keeper-raw.png` | Raw | The untouched generator output (1448 × 1086) of `pi-cache-keeper.png`. |
| `work/team-vs-solo-raw.png` | Raw | The untouched generator output (1448 × 1086) of `team-vs-solo.png`. |
| `about/mentoring-watercolor-raw.png` | Raw | Of `mentoring-watercolor.png`. |
| `logo-v3/gv-signature.png` | Earlier choice | A handwritten "GV" on its own, black on white: the earlier header mark and favicons, before the ink stamp. |
| `logo-v3/gv-signature.svg` | Earlier choice | The traced vector master of that header mark. |
| `logo-v3/gv-signature-raw.png` | Raw | Of `gv-signature.png`. |
| `portrait-v2/P1-pencil.png` | Earlier choice | The earlier portrait: a black-and-white pencil drawing. |
| `logo-v3/gv-geometric.png` | Not chosen | A lowercase "gv" in a round geometric style. |
| `logo-v3/gv-geometric-raw.png` | Raw | Of `gv-geometric.png`. |
| `logo-v3/gv-pixel.png` | Not chosen | "GV" in pixel blocks. |
| `logo-v3/gv-pixel-draft.png` | Not chosen | An earlier draft of the pixel "GV", with the grid showing. |
| `logo-v3/gv-pixel-16.png` | Not chosen | The pixel "GV" at 16 × 16 pixels. |
| `logo-v3/gv-terminal-tile.png` | Not chosen | A white "gv" and a block cursor on a navy rounded tile. |
| `logo-v4/L2-seal.png` | Not chosen | A yellow disc with a ring and a lowercase "gv". |
| `logo-v4/L2-seal-raw.png` | Raw | Of `L2-seal.png`. |
| `logo-v4/L3-interlocked.png` | Not chosen | The G and the V interlocked, in green. |
| `logo-v4/L3-interlocked-raw.png` | Raw | Of `L3-interlocked.png`. |
| `logo-v4/L4-brush.png` | Not chosen | A brush-painted "GV" with a yellow dot. |
| `logo-v4/L4-brush-raw.png` | Raw | Of `L4-brush.png`. |
| `logo-v4/L5-code.png` | Not chosen | A lowercase "gv" with a yellow underscore, like a cursor. |
| `logo-v4/L5-code-raw.png` | Raw | Of `L5-code.png`. |
| `logo-v4/L6-tile.png` | Not chosen | A green rounded tile with a white G over a V and a yellow dot. |
| `logo-v4/L6-tile-raw.png` | Raw | Of `L6-tile.png`. |
| `logo-v5/S1-signature-seal.png` | Not chosen | A yellow disc with a ring and the handwritten "GV" in the middle. |
| `logo-v5/S1-signature-seal-raw.png` | Raw | Of `S1-signature-seal.png`. It is the same picture, byte for byte, as `logo-v3/gv-signature.png`. |
| `logo-v5/S1-signature-seal-sizes.png` | Not chosen | S1 shown at 16, 32 and 44 pixels. |
| `logo-v5/S2a-stamp-signature.png` | Not chosen | A yellow round stamp reading "Gabriel Voicu" and "Since before AI" around the handwritten "GV". |
| `logo-v5/S2a-stamp-signature-raw.png` | Raw | Of `S2a-stamp-signature.png`. |
| `logo-v5/S2b-stamp-serif.png` | Not chosen | The same stamp with a bold serif "GV" in the middle. |
| `logo-v5/S2b-stamp-serif-raw.png` | Raw | Of `S2b-stamp-serif.png`. |
| `logo-v5/S2-stamp-size-checks.png` | Not chosen | A sheet that compares S2a and S2b at 16, 32 and 44 pixels. |
| `logo-v5/S3-wax-seal.png` | Not chosen | A green wax seal with a wavy edge and a white "GV". |
| `logo-v5/S3-wax-seal-raw.png` | Raw | Of `S3-wax-seal.png`. |
| `logo-v5/S3-wax-seal-sizes.png` | Not chosen | S3 shown at 16, 32 and 44 pixels. |
| `portrait-v2/P3-flat-vector.png` | Not chosen | A flat vector portrait on a yellow disc. |
| `portrait-v2/P3-flat-vector-raw.png` | Raw | Of `P3-flat-vector.png`. |
| `portrait-v2/P4a-duotone-yellow.png` | Not chosen | A yellow-and-black duotone portrait in a circle. |
| `portrait-v2/P4b-mono-on-disc.png` | Not chosen | A black-and-white portrait in a dark circle, over a yellow disc. |
| `portrait-v2/P5-friendly-comic.png` | Not chosen | A friendly comic-style portrait on a yellow disc. |
| `sea/pencil-sea.png` | Not chosen | A faint pencil sea, open water only, with no beach. |
| `sea/pencil-sea-raw.png` | Raw | Of `pencil-sea.png`. |
| `sea/pencil-shore-raw.png` | Raw | Of `pencil-shore.png`. |
| `logo-v2/folded-current-emblem.png` | Rejected | A folded-ribbon emblem built from a G and a V, in teal, dark green and orange. |
