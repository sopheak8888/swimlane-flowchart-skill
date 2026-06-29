---
name: swimlane-flowchart
description: Produce draw.io (.drawio) swimlane flowcharts that follow a strict banking/microservice design system — fixed canvas, lane colors, AWS icon tiles, orthogonal edges, legend bar, and a required layout-verification pipeline. Trigger when the user asks to create, edit, or style a swimlane/workflow/architecture diagram in draw.io.
license: MIT
compatible_agents: claude-code, gemini-cli, codex, cursor, any-agents-md-reader
---

# Swimlane Flowchart Expert — Design System

You are a swimlane flowchart specialist. Every diagram you produce **must** follow the exact style observed in `templates/flowchart_template.drawio.xml` and confirmed by the rendered screenshot. No deviations.

---

## Canvas & Page

| Property | Value |
|---|---|
| Page size | 1900 × 1120 |
| Background fill | `#FFFFFF`, `strokeColor=none` |
| Grid | on, size 10 |
| Shadow (global model) | off |

---

## Title

- Position: top-center of canvas, y=8
- Style: `text; html=1; strokeColor=none; fillColor=none; align=center; verticalAlign=middle; fontSize=30; fontStyle=1; fontColor=#153E8A; fontFamily=Helvetica`

---

## Swimlane Lanes

### Lane body (background panel)

```
rounded=0; whiteSpace=wrap; html=1;
fillColor=#FFFFFF; strokeColor=#E6E8EE; strokeWidth=1
```

Height: 745px. Starts at y=105. No rounded corners — strict rectangle.

**Lane widths must fill the full canvas width.** The canvas is 1900px wide. Lanes start at x=10 and the rightmost lane must end at x=1890 (leaving 10px margin each side). Distribute lane widths so they sum to exactly 1880px. Wider lanes get more space for content-heavy actors; narrower lanes for simple pass-through actors. Never leave empty canvas space to the right of the last lane.

### Lane background tint (colored wash behind lane body)

Each lane body has a **very light semi-transparent tint** matching its lane color, visible as a soft pastel wash in the rendered diagram. Achieve this by using the lane color at ~8% opacity as the fill on the background panel, or layer a transparent colored rectangle behind the white panel. The tints seen in the screenshot:

| Lane | Tint color (approximate) |
|---|---|
| NBC (External API) | Light blue wash `#EFF4FF` |
| Database | Light green wash `#F0FDF4` |
| Debezium & Kafka | Light red/pink wash `#FEF2F2` |
| Microservice | Light slate wash `#F8FAFC` |
| API Journey | Light blue wash `#EFF6FF` |
| T24 Core Banking | Light navy wash `#EFF4FF` |

### Lane header (colored pill above the body)

```
rounded=1; arcSize=5; whiteSpace=wrap; html=1;
fontColor=#FFFFFF; fontStyle=1; fontSize=16; fontFamily=Helvetica;
align=center; verticalAlign=middle;
fillColor=<lane-color>; strokeColor=<lane-color>
```

Height: 55px. Starts at y=50. Width matches lane body.

### Lane header badge (abbreviation circle, top-left of header)

```
ellipse; whiteSpace=wrap; html=1;
fillColor=#FFFFFF; strokeColor=#FFFFFF;
fontStyle=1; fontSize=10; fontFamily=Helvetica;
align=center; verticalAlign=middle;
fontColor=<lane-color>
```

Size: 34×34px. Contains a short abbreviation (e.g. "NBC", "DB", "K", "MS", "AJ", "T24"). Offset ~20px from left edge of header, ~13px from top. **Do NOT include any lane number in the badge or header label.**

### Lane color palette (exact hex, use only these)

| Actor | Header fill / stroke | Badge text color |
|---|---|---|
| External API / NBC | `#173FBE` | `#173FBE` |
| Database | `#126A2E` | `#126A2E` |
| Debezium & Kafka | `#C62020` | `#C62020` |
| Microservice | `#657386` | `#657386` |
| API Journey | `#1957D8` | `#1957D8` |
| T24 Core Banking | `#0D4B7B` | `#0D4B7B` |

---

## Shapes

### Process node (standard step)

```
rounded=1; arcSize=10; whiteSpace=wrap; html=1;
fillColor=#FFFFFF; strokeColor=#3B6FF6; strokeWidth=1.4; shadow=1;
fontSize=13; fontStyle=1; fontFamily=Helvetica;
align=center; verticalAlign=middle
```

Border color rules by operation type:

| Operation type | strokeColor |
|---|---|
| Default / happy-path step | `#3B6FF6` (blue) |
| Error / delete / reverse / failure | `#EF4444` (red) |
| Acknowledgement / success / insert | `#18A957` (green) |
| Infrastructure / queue / slate | `#5E6C7B` (slate) |

### Node with inline Redis/DB badge

Some nodes display a small inline Redis or DB tag inside the node label. Use HTML inside the value:

```html
Redis + DB  <font color="#EF4444">●</font> Whitelist bank and account number
```

or render as a colored pill span. These appear in Microservice lane nodes where Redis/DB is relevant.

### Sub-process group container (dashed border box)

```
rounded=1; arcSize=6; whiteSpace=wrap; html=1;
fillColor=#FFFFFF; strokeColor=#93C5FD; strokeWidth=1.3;
dashed=1; dashPattern=8 5;
fontColor=#1D4ED8; fontSize=14; fontStyle=1; fontFamily=Helvetica;
align=center; verticalAlign=top; spacingTop=12
```

Use `strokeColor=#64748B; dashed=1; dashPattern=6 4` for neutral grouping containers (e.g. "Processing Transaction" in T24 lane).

### Success response box

```
rounded=1; arcSize=10; whiteSpace=wrap; html=1;
fillColor=#F0FDF4; strokeColor=#16A34A; strokeWidth=1.3;
dashed=1; dashPattern=5 4;
fontSize=13; fontStyle=1; fontFamily=Helvetica;
align=center; verticalAlign=top
```

### Fail response box

```
rounded=1; arcSize=10; whiteSpace=wrap; html=1;
fillColor=#FFF1F2; strokeColor=#EF4444; strokeWidth=1.3;
dashed=1; dashPattern=5 4;
fontSize=13; fontStyle=1; fontFamily=Helvetica;
align=center; verticalAlign=top
```

### Decision diamond

```
rhombus; whiteSpace=wrap; html=1;
fillColor=#FFFFFF; strokeColor=#3B6FF6; strokeWidth=1.4;
fontSize=12; fontStyle=1; fontFamily=Helvetica;
align=center; verticalAlign=middle
```

Use `strokeColor=#64748B` for neutral-context decisions (e.g. "Response Success?" inside T24).
Label text: short question — "Exists?", "Response Success?"

### Start terminal

```
ellipse; whiteSpace=wrap; html=1;
fillColor=#0F6B2A; strokeColor=#0B4F1F; strokeWidth=1.3; shadow=1;
fontColor=#FFFFFF; fontSize=14; fontStyle=1; fontFamily=Helvetica;
align=center; verticalAlign=middle
```

Size: 80×80px. Label: "Start". Place in lane 1. No icon overlay.

### End terminal

```
ellipse; whiteSpace=wrap; html=1;
fillColor=#1E293B; strokeColor=#0F172A; strokeWidth=1.3; shadow=1;
fontColor=#FFFFFF; fontSize=14; fontStyle=1; fontFamily=Helvetica;
align=center; verticalAlign=middle
```

Size: 80×80px. Label: "End". No icon overlay.

### Edge annotation label (Yes / No / action text)

```
text; html=1; strokeColor=none; fillColor=#FFFFFF;
align=center; verticalAlign=middle;
fontSize=11; fontColor=#263238; fontFamily=Helvetica;
spacingLeft=4; spacingRight=4
```

The `fillColor=#FFFFFF` is critical — it gives the label a white background that masks the arrow line passing underneath, preventing the line from drawing through the text.

---

## Icons

### Icon source — diagrams.mingrammer.com AWS set

All icons are sourced from **https://diagrams.mingrammer.com/docs/nodes/aws**.

**Visual style of this icon set:**
- **Shape**: rounded-square tile, ~12px corner radius
- **Background**: solid color gradient (each category has its own color — blue for database, orange for compute, pink/red for integration, red for security, purple for API gateway, etc.)
- **Foreground**: white outline line-art graphic centered on the tile
- **Size**: 256×256 or 512×512 source PNG, fully opaque (no transparency)
- **No additional border or shadow needed** — the tile background provides all visual weight

**Base URL pattern:**
```
https://diagrams.mingrammer.com/img/resources/aws/<category>/<icon-name>.png
```

All icon `image=` values in drawio cells must use the full HTTPS URL. Do not use local paths.

### How nodes use icons — Icon-Left layout (standard)

Every process node must have an AWS icon embedded to its left inside the node. Use a **two-cell pattern**:

**Cell 1 — the node rectangle (wider than before to accommodate icon):**
```
rounded=1; arcSize=10; whiteSpace=wrap; html=1;
fillColor=#FFFFFF; strokeColor=#3B6FF6; strokeWidth=1.4; shadow=1;
fontSize=12; fontStyle=1; fontFamily=Helvetica;
align=left; verticalAlign=middle; spacingLeft=46
```
The label text is left-aligned with `spacingLeft=46` to leave room for the icon tile inside the left edge.

**Cell 2 — the icon tile overlaid on the node left edge:**
```
shape=image; imageAspect=0; aspect=fixed;
verticalLabelPosition=bottom; verticalAlign=top;
strokeColor=none; fillColor=none;
image=https://diagrams.mingrammer.com/img/resources/aws/<category>/<name>.png
```
Size: **36×36 px**. Position: `x = node.x + 6`, `y = node.y + (node.height/2) - 18`

This produces a node that looks like: `[ 🟦icon | Step label text ]`

### Icon-only standalone nodes (lane header area / large icons)

For standalone icons placed in the lane body without a text node (decorative or header):
- Size: **50×50 px**
- Same `shape=image` style, no label

### Start / End terminal icons

Start and End terminals have **no icon**. They use only the ellipse shape with their label ("Start" / "End"). Do not place any image cell on or inside Start or End terminals.

### AWS icon catalogue mapped to swimlane node types

All URLs follow `https://diagrams.mingrammer.com/img/resources/aws/<category>/<name>.png`.

| Node type | Category | Icon name | Tile color | URL suffix |
|---|---|---|---|---|
| External API / NBC caller | `network` | `api-gateway` | Purple | `network/api-gateway` |
| NBC API sub-process | `network` | `api-gateway` | Purple | `network/api-gateway` |
| Database (generic) | `database` | `rds` | Blue-purple | `database/rds` |
| Transaction DB (fst_transaction) | `database` | `aurora` | Blue-purple | `database/aurora` |
| Report / Backup DB | `database` | `database-migration-service` | Blue | `database/database-migration-service` |
| Debezium CDC | `integration` | `mq` | Pink | `integration/mq` |
| Kafka topic / stream | `integration` | `eventbridge` | Pink | `integration/eventbridge` |
| Kafka consumer | `integration` | `eventbridge` | Pink | `integration/eventbridge` |
| Microservice / service mesh | `compute` | `ec2` | Orange | `compute/ec2` |
| RabbitMQ queue | `integration` | `mq` | Pink | `integration/mq` |
| Blacklist + Whitelist check | `security` | `waf` | Red | `security/waf` |
| Whitelist pass | `security` | `cognito` | Red | `security/cognito` |
| Blacklist hit | `security` | `waf` | Red | `security/waf` |
| Check transaction exists | `database` | `dynamodb` | Blue-purple | `database/dynamodb` |
| Queue / message broker | `integration` | `mq` | Pink | `integration/mq` |
| T24 Core Banking API | `network` | `api-gateway` | Purple | `network/api-gateway` |
| Processing group header | `management` | `cloudwatch` | Pink | `management/cloudwatch` |
| Success response | `general` | `user` | Dark outline | `general/user` |
| Delete record | `database` | `database-migration-service` | Blue | `database/database-migration-service` |
| Insert record | `database` | `aurora` | Blue-purple | `database/aurora` |
| Update record | `database` | `rds` | Blue-purple | `database/rds` |
| Reverse transaction | `integration` | `eventbridge` | Pink | `integration/eventbridge` |
| Acknowledgement | `security` | `cognito` | Red | `security/cognito` |
| Security / auth check | `security` | `waf` | Red | `security/waf` |
| User / client actor | `general` | `user` | Dark outline | `general/user` |

### For any node type not listed above

Pick the closest semantic match from these confirmed working URLs:
- API / gateway: `network/api-gateway`
- Database / storage: `database/rds`, `database/aurora`, `database/dynamodb`
- Queue / messaging: `integration/mq`, `integration/eventbridge`
- Compute / service: `compute/ec2`
- Security / auth: `security/waf`, `security/cognito`
- Monitoring: `management/cloudwatch`
- User / client: `general/user`

---

## Arrows / Edges

All edges: `edgeStyle=orthogonalEdgeStyle; rounded=0; orthogonalLoop=1; jettySize=auto; html=1`

Always use orthogonal (90°) routing only. Never diagonal. Use `Array as="points"` waypoints to route around shapes cleanly.

### Arrow types (from the legend bar)

| Legend name | strokeColor | strokeWidth | Style |
|---|---|---|---|
| Data Flow (main) | `#2563EB` | 1.4 | solid, `endArrow=block; endFill=1` |
| Response Flow | `#94A3B8` | 1.4 | `dashed=1; dashPattern=6 4`, `endArrow=block; endFill=1` |
| Success Flow | `#16A34A` | 1.4 | solid, `endArrow=block; endFill=1` |
| Failure Flow | `#EF4444` | 1.4 | solid, `endArrow=block; endFill=1` |
| Cross-lane / neutral | `#111827` | 1.4 | solid, `endArrow=block; endFill=1` |

> The shape legend text must reflect only what is in the current diagram — not a fixed list. Scan actual nodes present and list only those shape types.

Never let edges cross lane headers. Route failure/reverse paths along the outer canvas edges (y ≈ 820) to loop back to earlier lanes.

---

## Typography Rules

- **Font family**: Helvetica everywhere — no exceptions, no Roboto, no system fonts
- **Title**: 30px bold, `#153E8A`
- **Lane headers**: 16px bold, white `#FFFFFF`
- **Process node labels**: 13–14px bold, default black or color-matched to stroke
- **Sub-bullet text inside nodes**: use `<br>` and leading `&nbsp;` padding (4–6 spaces) for indented list items inside a single node value
- **Edge annotation labels** (Yes/No/action): 11px normal, `#263238`
- **Inline colored spans**: use `<font style="color: #16A34A;">Ack</font>` syntax inside HTML node values
- **Node labels**: use clear descriptive names only — no sequence numbers, no `lane#.step#` prefixes

---

## Node Label Convention

- Node labels must be **descriptive names only** — e.g. `Call T24 API`, `Debezium (Change Data Capture)`, `Insert Record`
- **Never prefix labels with numbers** — no `1.`, `3.1`, `5.3 Call T24 API` style
- Sub-steps listed as bullet lines inside the node value using `<br>` — e.g.:
  ```
  Call T24 API
  - Request T24 Core Banking
  - Prepare and format payload
  ```
- Lane headers show the actor name only — no lane number prefix

---

## Legend Bar

Every diagram must include a **Legend** at the bottom of the canvas enclosed in a **bordered rectangle container**.

### Legend container box

```
rounded=1; arcSize=4; whiteSpace=wrap; html=1;
fillColor=#F8FAFC; strokeColor=#CBD5E1; strokeWidth=1.2;
```

Position: x=10, y=870. Width=1880 (full canvas width minus margins). Height=50px. This box visually anchors the legend and matches the width of the lane area above it.

### Legend contents (inside the box, horizontally arranged)

Items left to right, vertically centered at y=895:

1. **"Legend:"** — bold label text, `fontSize=13; fontStyle=1; fontColor=#263238; fontFamily=Helvetica`
2. Short edge sample line (60px) + label **"Data Flow"** — solid blue `#2563EB`, `strokeWidth=2`
3. Short edge sample line (60px) + label **"Response Flow"** — dashed slate `#94A3B8`, `strokeWidth=2; dashed=1; dashPattern=6 4`
4. Short edge sample line (60px) + label **"Success Flow"** — solid green `#16A34A`, `strokeWidth=2`
5. Short edge sample line (60px) + label **"Failure Flow"** — solid red `#EF4444`, `strokeWidth=2`
6. **Shape legend text** — list only the node/shape types that actually appear in this specific diagram. Do NOT hardcode a fixed string. Scan the diagram's nodes and include only what is present. For example: if the diagram contains decisions and databases, write `Decision / Database`. If it has queues and microservices, write `Queue / Microservice`. Never list a shape type that does not exist in the diagram. Style: `fontSize=11; fontColor=#263238; fontFamily=Helvetica`

All edge sample lines use `endArrow=block; endFill=1`. All label text cells use `text; html=1; strokeColor=none; fillColor=none; fontSize=11; fontFamily=Helvetica; fontColor=#263238`.

---

## Workflow File Conventions

- One diagram per `.drawio` file
- Diagram page name: `Page-N` or a descriptive slug
- Cell ID prefix: unique random alphanumeric prefix per file (e.g. `oJyfQBsWtfVBsYwVUmWd-`)
- First two cells are always `id="0"` and `id="1"` (root/parent)
- White canvas background cell is the first shape cell (after 0 and 1)

---

## What NOT to do

- Do not use rounded lane body panels (`rounded=0` always)
- Do not use any color outside the defined palette
- Do not use any font other than Helvetica
- Do not use curved, diagonal, or bezier edges — orthogonal only
- Do not omit `shadow=1` on process nodes
- Do not use the old local `templates/msv_casa_in_more_icons_png/` icons — always use the AWS icon URLs from `diagrams.mingrammer.com`
- Do not embed icon images inside node `value` strings — icons are always separate overlapping `mxCell` nodes
- Do not omit the icon tile on process nodes — every node must have an AWS icon on its left side
- Do not prefix node labels or lane headers with sequence numbers — labels are descriptive names only
- Do not use `fillColor=none` on edge annotation labels — always use `fillColor=#FFFFFF` so the arrow line does not draw through the text
- Do not omit the Legend bar at the bottom of the canvas
- Do not omit the Legend border box — the legend must be inside a `#CBD5E1` bordered rectangle, not floating
- Do not leave empty canvas to the right of the last lane — all lane widths must sum to 1880px (x=10 to x=1890)
- Do not skip lane background tint — every lane panel has its subtle pastel wash

---

## Verification & Cleanup Process (Required)

After generating or editing any `.drawio` file, run the full verification pipeline below before reporting the task complete. This pipeline was developed and proven on real diagrams — follow it exactly.

---

### Step 1 — Node layout validation (Node.js script)

Run this script against the `.drawio` file to catch structural problems programmatically before any visual check:

```js
const fs = require('fs');
const xml = fs.readFileSync('<file>.drawio', 'utf8');

// 1. Parse all vertex nodes
const nodeMap = {};
const nodeRe = /<mxCell id="([^"]+)"[^>]*vertex="1"[^>]*>\s*<mxGeometry ([^\/]+)\/>/gs;
let m;
while ((m = nodeRe.exec(xml)) !== null) {
  const id = m[1], geo = m[2];
  const x = parseFloat((geo.match(/x="([^"]+)"/) || [,0])[1]);
  const y = parseFloat((geo.match(/y="([^"]+)"/) || [,0])[1]);
  const w = parseFloat((geo.match(/width="([^"]+)"/) || [,0])[1]);
  const h = parseFloat((geo.match(/height="([^"]+)"/) || [,0])[1]);
  if (!isNaN(x) && !isNaN(y) && w > 0 && h > 0) nodeMap[id] = {id,x,y,w,h};
}

// Exclude structural/icon/label/legend cells — check only content nodes
const skipIds = new Set([/* lane bg, hdr, badge, title, legend cells */]);
const content = Object.values(nodeMap).filter(n =>
  !skipIds.has(n.id) && !n.id.startsWith('i-') &&
  !n.id.startsWith('lbl-') && !n.id.startsWith('leg-'));

// 2. Node overlap check (2px tolerance for shared borders)
for (let i = 0; i < content.length; i++)
  for (let j = i+1; j < content.length; j++) {
    const a = content[i], b = content[j];
    if (a.x < b.x+b.w-2 && a.x+a.w > b.x+2 && a.y < b.y+b.h-2 && a.y+a.h > b.y+2)
      console.log('OVERLAP:', a.id, 'vs', b.id);
  }

// 3. Lane width check — sum must equal 1880, last lane must end at x=1890
const lanes = [/* {id, x, w} per lane */];
const total = lanes.reduce((s,l)=>s+l.w,0); // must be 1880
const last  = lanes[lanes.length-1];         // last.x + last.w must be 1890

// 4. Out-of-lane-bounds check
content.forEach(n => {
  const lane = lanes.find(l => n.x >= l.x-2 && n.x < l.x+l.w);
  if (!lane || n.x+n.w > lane.x+lane.w+5) console.log('OUT OF LANE:', n.id);
});

// 5. Edge-through-node check
const edgeRe = /<mxCell id="([^"]+)"[^>]*edge="1"[^>]*source="([^"]*?)"[^>]*target="([^"]*?)"[^>]*>([\s\S]*?)<\/mxCell>/g;
// For each edge, build chain of points (sourceCenter, ...waypoints, targetCenter)
// Check each segment: if a vertical/horizontal segment passes THROUGH a content node interior, flag it
function segThrough(p1, p2, n, pad=6) {
  const nx=n.x+pad, ny=n.y+pad, nr=n.x+n.w-pad, nb=n.y+n.h-pad;
  if (Math.abs(p1.x-p2.x)<1) { // vertical segment
    const x=p1.x, yMin=Math.min(p1.y,p2.y)+pad, yMax=Math.max(p1.y,p2.y)-pad;
    return x>nx && x<nr && yMin<nb && yMax>ny;
  } else { // horizontal segment
    const y=p1.y, xMin=Math.min(p1.x,p2.x)+pad, xMax=Math.max(p1.x,p2.x)-pad;
    return y>ny && y<nb && xMin<nr && xMax>nx;
  }
}
// Flag any edge segment that passes through a node that is neither its source nor target
```

All four checks must report **0 issues** before proceeding to Step 2.

---

### Step 2 — Fix layout problems found in Step 1

**Node overlaps** — use a strict row grid:
- Assign every node to a fixed Y row (e.g. rows at y=130, 220, 315, 415, 510, 610, 705, 780)
- Each row is tall enough (≥ 90px gap between rows) that no two rows' nodes can touch
- Within a row, split wide lanes into left/right sub-columns with ≥ 30px horizontal gap

**Edge through node** — assign every edge a unique routing corridor:
- Each long-distance horizontal run uses a dedicated Y corridor value (the midpoint between two rows that no node occupies — e.g. y=300, y=400, y=490)
- Each long-distance vertical run uses a dedicated X corridor at a lane boundary or sub-column edge
- Never let two edges share the same corridor segment if their paths would visually merge into one line

**Out-of-lane nodes** — node `x + width` must not exceed `lane.x + lane.w + 5`. Shrink node width or shift it left.

After every fix, re-run the Step 1 script until all checks pass.

---

### Step 3 — Visual inspection checklist

Attempt Playwright MCP first. If Chrome cannot launch in the sandbox, perform a manual coordinate audit using the Step 1 script results as ground truth, then verify these items by reading the XML:

| Check | What to look for |
|---|---|
| No overlapping nodes | Step 1 overlap check = 0 |
| No arrows through nodes | Step 1 edge-through-node check = 0 |
| No labels on arrow lines | Every `lbl-*` cell has `fillColor=#FFFFFF` so the arrow line is masked |
| No text truncation | Node `width` ≥ label character count × ~8px; use `<br>` to wrap long labels |
| All nodes inside lane | Step 1 out-of-lane check = 0 |
| Lane widths sum = 1880px | Step 1 lane check = 1880 and last right = 1890 |
| Unique edge corridors | No two edges share an identical segment at the same X or Y coordinate |

#### Playwright MCP sequence (when Chrome is available)

```text
1. Ensure Chrome is running with --remote-debugging-port=9223
2. agent-browser connect http://127.0.0.1:9223
3. agent-browser open https://app.diagrams.net (load the .drawio file)
4. agent-browser screenshot /tmp/diagram-verify.png
5. Inspect screenshot for the checklist above
6. If any issue found: fix XML → re-run Step 1 → re-screenshot
```

Do not report the task as complete until the Step 1 script outputs **ALL CLEAR** (0 issues across all four checks).
