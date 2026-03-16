# LithOS — Design Document
*A personal operating system for ADHD brains*

---

## Vision & Philosophy

LithOS is not a to-do list. It is an external operating system for executive function — a system you can run on when your brain's built-in scheduler is unreliable.

Traditional task managers fail ADHD brains because they show you everything at once. The full backlog triggers overwhelm, which triggers avoidance, which triggers guilt. LithOS inverts this: it hides the whole and hands you the nibble. One small, gnawable thing at a time.

The core design principles:

- **Zero friction capture** — the cost of dumping a task must be near zero or it won't happen
- **Remove the choice** — draw a task randomly so you don't have to decide
- **Hide the whole** — never surface the full pile unprompted
- **Make the nibble visible** — splitting a task into subtasks is a first-class action, not an afterthought
- **Accumulate proof** — ADHD brains are often convinced they never finish anything; LithOS builds a permanent physical record that they do

The name reflects this identity: *lithos* (stone) + OS (system). Your completed work becomes stone. Permanent, heavy, real.

---

## Core Task System

### Capture
The primary screen is a dump field. Open app, type, done. No categories, no due dates, no friction on input. Tasks enter the heap immediately.

### Weighting
Every task sits in one of four states:

| State | Effect |
|---|---|
| **Front Burner** | Higher probability of being drawn |
| **Normal** | Standard draw weight |
| **Back Burner** | Lower probability of being drawn |
| **Shelved** | Removed from rotation; optional return date |

Users adjust weighting after a task is drawn, or from the task list. Shelved tasks can auto-return to Normal after a set duration.

### The Draw
A prominent button pulls one task at random, weighted by burner state. This is the primary interaction loop.

**Scheduled draws** — optional daily reminders that surface a task at a set time.

**App gating (stretch goal)** — before opening a distracting app, LithOS surfaces a draw. Complete the task (or a subtask) to proceed. Implemented via Android Accessibility Services or iOS Screen Time API. This is the hardest feature to build and scoped to a later version.

---

## Task Tree System

### Splitting
When a drawn task feels too large, the user can split it into subtasks. Subtasks are tracked under the parent as a **Project**. Subtasks can themselves be split, forming a tree of arbitrary depth.

The app's job is to only ever surface leaf nodes — the actual gnawable nibbles — not the project root.

### Prerequisites
A task can be marked as requiring another task first. When a blocked task is drawn, LithOS either:
- Silently swaps to the prerequisite instead, or
- Shows the drawn task and prompts: *"This needs X first — swap?"*

The user is never shown a task they cannot act on without explanation.

### Composite Blocks
When all subtasks under a project are completed, the project itself is marked complete and becomes a **composite block** in the Lithoyard — larger than standard blocks, sized proportionally to the number of subtasks it contained. 

The composite block is formed via a merge animation: the subtask blocks slide together, rumble, flash, and lock into a single irregular slab. This is the primary satisfying moment for completing a large piece of work.

---

## The Lithoyard

The Lithoyard is a persistent 2D physics sandbox where completed tasks live as blocks. It is proof of work — a physical monument to everything you have ever finished.

### Blocks
- Each completed task drops a block into the yard
- Blocks have identity — tap any block to see the task name and completion date
- Standard tasks = standard rectangular blocks
- Composite (project) blocks = larger irregular slabs
- Block sizing reflects the relative weight of the work

### Persistence
The Lithoyard is permanent. Blocks accumulate over the lifetime of the app. Older sections render as static geometry; only the active top layer is simulated. The full block history is stored in SQLite and can be backed up as JSON to Google Drive or iCloud.

### Physics
- V0: 2D physics via `forge2d` (Dart/Flutter Box2D port)
- Future: Optional 3D rewrite with Odin compiled to WASM
- Simulation runs for a few minutes after a task is completed, then the yard settles

### The Shop
Completing tasks earns **coins** alongside blocks. Coins are spent in the shop on:

**Structure Presets** — auto-arrange your blocks into a formation before knocking them down:
- Pyramid
- Domino line
- Tower
- Castle / wall
- More unlockable

**Destruction Tools:**
- Wrecking ball
- Explosion
- Bowling ball
- Trebuchet
- Tornado (environmental)

**Block Skins:**
- Stone, wood, glass, gold
- Milestone skins (e.g. gold block for 100th completed task)

**Environmental Effects:**
- Gravity modifiers
- Wind

The shop creates a meta-progression loop: completing tasks → coins → unlocking satisfying destruction → motivation to complete more tasks.

---

## Stack

### Client
- **Flutter** — cross-platform mobile (iOS/Android), potential desktop later
- **SQLite** (via `drift` or `sqflite`) — offline-first, all task and block data stored locally
- **forge2d** — Flutter-native Box2D bindings for Lithoyard physics (v0)

### Server (optional, later)
- **Go + PostgreSQL** — if cross-device sync is added
- Primary motivation: preservation of the Lithoyard across devices
- V0 uses Google Drive / iCloud JSON export as backup instead

### Physics (future)
- **Odin → WASM** — potential rewrite of physics layer for 3D Lithoyard

---

## V0 Scope

The minimum version that proves the concept:

- [ ] Frictionless task capture
- [ ] Draw button with weighted randomness
- [ ] Front burner / back burner / shelved states
- [ ] Task splitting with parent tracking (project tree)
- [ ] Prerequisite linking
- [ ] 2D Lithoyard with forge2d
- [ ] Block identity (tap to see task)
- [ ] Composite block merge animation
- [ ] Coin earning
- [ ] Basic shop (2-3 destruction tools, 1-2 structure presets)
- [ ] Google Drive JSON backup

### Out of scope for V0
- App gating / screen time integration
- Scheduled draw notifications
- 3D physics
- Full shop catalog
- Server sync

