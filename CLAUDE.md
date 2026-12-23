# All 50 Plates — Agent Notes

Agent workflow notes live outside the repo so they stay the same on every branch:
@~/.claude/projects/-Users-jimd-Developer-all-50-plates/agent-notes.md

This file holds facts about the code. Commit any edit to it in the same commit as the code change it describes.

## Docs

- `docs/plans/` and `docs/brainstorms/`: active planning. Every plan has an `## Open Items` section.
- `docs/solutions/`: documented solutions to past problems, by category, with YAML frontmatter
  (`module`, `tags`, `problem_type`). Relevant when implementing or debugging in a documented area.
- `feedback/`: the intake from other projects and Jim (inbox, shelf, declined log). Rules in
  `feedback/README.md`. At session start, if `feedback/inbox/` holds anything besides its README,
  tell Jim how many items are waiting (the `resume` skill does this).

iOS SwiftUI app for tracking US license plates spotted on road trips (50 states + DC). Developer: Jim Dabrowski. Designer: Eric Ziegler (works on `eziegler/*` branches; `SegmentsView` is his component, so coordinate before changing it). No external dependencies, no tests yet.

## Read this first: state of the repo (as of 2026-10-26)

Jim previously worked on this on another machine with agents, then wiped that machine before everything was pushed. **This clone is the best remaining copy.** Whatever was only on the old machine is gone, so don't go looking for it.

- **`develop` (checked out, default branch)** is the shipped app (~v1.3). It has **none of the refactor work**: no `@Observable`, no tests, no iPad layout. Last commit `7120bcd` (Aug 2023).
- **`main`** is `develop` plus a "Updated version number to 1.3.1" commit (Xcode project still says `MARKETING_VERSION = 1.3.0` on `develop`).
- **`feature/add-claude`** (local and origin, one commit `af2568c` on top of `develop`) is the only place the planning docs survive. It adds `CLAUDE.md`, `REFACTORING_PLAN.md`, `_v2`–`_v4`, **`REFACTORING_PLAN_FINAL.md`** (authoritative), and `REFACTORING_REVIEW*.md`. They are docs only, with no code. Read them with `git show feature/add-claude:REFACTORING_PLAN_FINAL.md`. That branch's CLAUDE.md is a longer, older version of this file. Merging the docs into `develop` is Jim's call, so ask first.
- `origin/feature/mvvm` is an old (May 2023) MVVM attempt, already merged via PR #1. Reference only.
- **Lost and unrecoverable** (named in the old CLAUDE.md, not on origin): branches `feature/ipad`, `feature/swipe-to-find`, `feature/convert-to-classes`, and stashes (iPad WIP, a bad filter attempt, temp develop work). If iPad or swipe-to-find comes up, it starts from scratch. The plan docs may hold design notes worth mining.
- **No refactor phase has been started.** Phase 1 (branch `refactor/app-model`) was fully specced but never implemented, as far as anything recoverable shows.

## Refactor plan in brief (details in `REFACTORING_PLAN_FINAL.md` on `feature/add-claude`)

Goals: clean MVVM, iPhone + iPad adaptive layout, Liquid Glass with light/dark, tests, new SVG plate art. Target iOS 17 minimum. Each phase merges to `develop` before the next starts.

1. `refactor/app-model`: `AppModel` to `@Observable` (`@State` / `.environment` / `@Environment(AppModel.self)`), derived state becomes computed properties (keep the `.sorted { $0.state < $1.state }`), fix the bugs below, move `aboutIsShowing` into the view layer, delete `Views/LicensePlate/LicensePlateViewModel.swift`.
2. `refactor/mvvm`: rename `AppModel` to `PlatesViewModel` (standalone commit), `SegmentsView` takes `Binding<ListFilterState>`, delete `SettingsView.swift`, wrap `MockDataStore` in `#if DEBUG`.
3. `refactor/testing`: XCTest target.
4. `feature/adaptive-layout`, 5. `feature/liquid-glass`, 6. `feature/new-plate-images`.

**Decision gates before Phases 4–5 (need Jim and Eric):** (1) replace `AppHeaderView` with a native NavigationStack bar or keep it custom; (2) Dynamic Type for Futura, or skip; (3) Eric supplies light/dark color values and the `SegmentsView` and iPad card design.

## Verified facts about the current code

- Architecture: `AppModel` (`ObservableObject`) is injected with `@StateObject` and `@EnvironmentObject`. `DataStore` and `MockDataStore` implement `LicensePlateStoreProtocol`. `LicensePlateModel` is a `Codable` struct; `date` is an optional ISO8601 string.
- Persistence: plist in the Documents directory. Seed data is `Resources/plates.plist` (51 entries). **State is saved only on `scenePhase` changes** (`All_50_PlatesApp.swift`); `tapped()` does not save, so a crash mid-session loses data.
- Filter state is stored in UserDefaults (`Key.UserDefaults.listState`). `AppModel.init` still carries a legacy `listIsFiltered` migration.
- Known bugs the plan fixes:
  - `LicensePlateModel.encode(to:)` uses `encode`, not `encodeIfPresent`, for `date`. A plist can't encode nil, and `DataStore` only `print`s the error. **Not a live bug today** (`tapped()` writes `""`, never nil), but it becomes silent data loss the moment dates become nil as Phase 1 intends, so the encoder/decoder fix must ship in the same change.
  - `reset()` re-fetches from the store, which is wrong for `MockDataStore` (its reset is a no-op).
  - `tapped()` mutates with `removeAll` plus `append` and also writes `""` rather than nil into `date` when un-finding a plate.
- Dead code: `Views/SettingsView.swift` (stale colors, duplicate `CompanyView`) and `Views/LicensePlate/LicensePlateViewModel.swift` (unreferenced).
- **Project settings disagree with the plan.** The pbxproj has `IPHONEOS_DEPLOYMENT_TARGET = 16.0` (app target; project level 14.5) and `TARGETED_DEVICE_FAMILY = 1` (iPhone only). The plan assumes iOS 17 and iPad. Bump these as part of Phase 1 and Phase 4.
- Version: `MARKETING_VERSION = 1.3.0` on `develop`. There is one git tag, `v1.2.0(5)`.
- `README.md` is stale: it says v1.0, "Known issues: None", and lists planned features (congrats modal, Apple Watch app, iPad grid).
- The repo tracks some Xcode user data (`xcuserdata/jim.xcuserdatad/`). Leave it alone.

## Conventions

- Pure Swift/SwiftUI plus AVFoundation. Don't add packages.
- Colors come from the asset catalog through `Utilities/ColorUtils.swift`; no hardcoded colors. Fonts are Futura and Georgia via `ISFont.swift` / `FontUtils.swift` (fixed sizes today).
- Haptics go through `HapticUtils`. `DeveloperToolsView` is a DEBUG-only UI sandbox.
- Plate images are in `Resources/Assets.xcassets/StatePlateImg/<2-letter code>`. The code in `plates.plist` is also the asset name.

## Build

Open `All 50 Plates.xcodeproj` in Xcode (scheme `All 50 Plates`). See the global `~/CLAUDE.md` for the `DEVELOPER_DIR` prefix and simulator rules. Build is untested on this machine since the clone.
