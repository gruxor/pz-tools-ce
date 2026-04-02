# PZ Mapping Tools: Community Edition
This repository would be impossible without the ongoing arduous work of **Tim Baker** and many others at TIS, as well as **Alree/Unjammer** who has worked toward making Project Zomboid mapping easier for everyone for years. You can find links to each of their respective repositories (that served as the foundation of this project) inside the "tiled" and "pzworlded" readmes, via the submoduled repos.

## What is this?
This is a fork of the Project Zomboid mapping tools TileZed and WorldEd that merges some of the changes from Alree/Unjammer's popular "unofficial" builds with the current branch of the official tool repos, specifically in regards to Build 42. Additional fixes, additions, improvements, and so on have been built on top of this repository as well. For more information on the motive behind this, check out the **Goals** section further below.

All releases here are likely a work in progress, potentially unstable, and derived from two projects that are notoriously unstable to begin with, by no real fault of either upstream author. Keep this in mind and *back up your files often.*

**This repository, the authors of its changes, and any releases found on this page are not associated with The Indie Stone in any way. Please do not bother their team(s) with complaints or reports about issues found or experienced while using these builds.**

### Discord
Need help with the tools or want to show off your work? Join the [Unofficial Project Zomboid Mapping Discord](https://discord.gg/CFuNM8rtCp)!

## Table of contents
- [What is this?](#what-is-this)
- [Discord](#discord)
- [Changes](#changes)
- [What's new?](#whats-new)
	- [WorldEd](#worlded)
	- [TileZed](#tilezed)
	- [BuildingEd](#buildinged)
- [Goals](#goals)
- [Contributing](#contributing)
- [Build Guide](#build-guide)
	- [Dependencies](#dependencies)
	- [Quick start](#quick-start)
	- [Build script options](#build-script-options)
	- [Output layout](#output-layout)
	- [Build issues](#build-issues)

# Changes
This will attempt to document some (but likely not all, by any means) of the changes in this version, as well as some features inherited from the two repos this fork is based on. In the future, this may be modified or removed as the changes become more distant, and changes may instead be included with each post to Releases.

The *rough estimate* of where the change/update originated will be marked using the following legend:

- (T): TIS/Tim Baker's repo
- (U): Unofficial/Unjammer's repo
- (C): Community/Crater's repo, this one

The commit history between the three is a little messy (though hopefully less so, now) so these notes may be off and are most certainly incomplete.

## What's new?
- **(T): Compatibility with Build 42 features** such as basements, 64-level chunks, cross-cell buildings, and correct binary generation for the new 256-based grid.
- **(T): Shortcuts editor** allowing for certain actions to be bound/rebound to keyboard combinations.
- **(T): Cross-cell building support was expanded**, including overlapping lot visibility and handling when working across cell boundaries.
- **(T/U/C): Theme options and multiple new themes**, allowing for not only dark mode but also configurable restyling overall of UI elements.
- **(T/U/C): Up-to-date data for tilesheets, rules, configuration, etc.**, as well as some useful configurations/scripts from the mapping community.
- **(C): New Windows-oriented build scripts** that actually work out of the box (sorry Linux/Mac users, you're on your own) with automatic dependency pathfinding, color-coded fancy output via a PowerShell wrapper, and less noisy/more usable build logs overall
- **(C): Level selector is now numerical with +/- buttons**, which solves the issue Build 42's 64 levels introduced, which turned the level selector into a screen-spanning dropdown nightmare
- **(C): User data is now located in a shared `.userdata` folder.** Functionally the same as the old `.TileZed` folder, but much less confusing in name and no longer creates folders a level above the tool directory (or in `C:/Users/` and so on). This rename should avoid conflicts with old data/missing data and is still configurable like before. Releases also ship with default data to avoid common issues (e.g. launching WorldEd before TileZed has created the data).

### WorldEd
- **(T): "Show Lot Floors Only" and map-browsing quality-of-life improvements** were added, including maps-dock filename filtering and better visual handling while editing.
- **(T): New map utility features** including "Read Object from Lua" and "Add Feature Image" support.
- **(T): Cell thumbnail visibility can now be toggled and remembered per world** (`thumbnails.txt`), making large map navigation less of a pain.
- **(U): Road Generation for the InGameMap reinstated from old code** and fixed up a lot. Still has some tuning/sensitivity issues from before, but is overall quite functional.
- **(U): Biomemap Generator: A tool that can generate the B42 biome map images** using a rough estimate based on the map's base/vegetation images.

### TileZed
- **(T): Data/editor improvements for tilesets** such as jumbo trees and updated wall-overlay behaviors.
- **(T): Tile-property editing improvements** including the "Paste Filtered Properties" command in TileDefDialog.
- **(T): Tilesets dialog now supports export/import/reload controls,** which makes sharing and syncing tileset configs much easier.
- **(C): Tilesets menu should now display the proper images/tiles for the selected set.** No idea which builds had this bug or how far back it went, but it should hopefully be fixed now.

### BuildingEd
- **(T): 30-degree roof support** was added/expanded, including slopes, corners, peaks, caps, quads, and dormer variants.
- **(T): Export/import/reload controls for BuildingTiles and BuildingFurniture data** were added/modified to improve data sharing and recovery, to some extent.
- **(T): More editing quality-of-life changes** including room editor undo/redo improvements, better tool keybinds, and additional placement tools.
- **(T): Additional object/window/frame shape coverage** (including new frame variants) was added to match newer B42 content.
## Goals
This project attempts to create a repository that's easier to modify, build, and update for any developers in the community that wish to do so. Previously this community role was almost entirely delegated to Alree, mainly out of a lack of anyone else willing/able to do so. As I have different long-term goals (another editor entirely), I also didn't wish to take up that responsibility myself fully, but also realized the demand for updated and polished tools sooner than the official tool release. With Alree's departure from the mapping community (partially returned now, it seems, but still), I felt it'd be a good idea to try the following:

- Make building the projects easy, both via build scripts and removing hardcoded paths, but also by providing actual build instructions (the old ones were just inherited from the ancient Tiled build iirc).
- Mend the gap between the unofficial build and the official in terms of commit history and arbitrary diffs introduced (naming, formatting, mostly semantic changes), making it easier for future developments from the official branch to be merged downstream in a conventional way (and potentially upstream, with the changes being easier to sift through, should TIS want them).
- Avoid potential future stagnation/inaccessibility with regard to future versions, should Alree or myself ever become disinterested while TIS hasn't released an official build.

# Contributing
I welcome any and all contributions, bug fixes, and so on in the form of pull requests on the respective submodule repos. Additionally, bug reports can be submitted in Issues or by contacting me (or any later maintainers) on the Unofficial Project Zomboid Mapping Discord linked at the top.

Try to keep changes concise and matching the upstream repo as much as possible, i.e. no formatting swaps or nitpicks in terms of things like includes/spacing/etc. even in the case of it being an objective improvement. There's a lot of messy stuff in this codebase inherited from the original Tiled editor conversion (originally in Java iirc, but not affiliated with TIS or Zomboid in any way).

## Build Guide
This repo is set up for Windows-first builds. Linux/macOS users will probably need to adapt the scripts manually or use a VM/dual-boot.

### Dependencies
Install these before running builds:

1. **Git for Windows (or any similar git tooling, GitHub desktop app, etc.)**  
	 https://git-scm.com/download/win
2. **Visual Studio Build Tools 2022** (or VS 2022) with C++ toolchain  
	 https://visualstudio.microsoft.com/downloads/  
	 Required workload: **Desktop development with C++** (which you can find in the VS Installer if you're using that method)
3. **Qt 5.15.2 (MSVC 64-bit kit)** via Python installer
     Due to Qt being somewhat terrible, it's sometimes a challenge to get this dependency without an account (where Qt will bury you in links, installers, latest versions that won't work here, download tooling suites, pay for licensing, etc. despite these older sources being 100% open), so I recommend using a Python tool to install this dependency instead.

     If you don't have Python, install it from here: https://www.python.org/downloads/windows/

	 In PowerShell, run:

	 ```powershell
	 py -m pip install --user aqtinstall
	 py -m aqt install-qt windows desktop 5.15.2 win64_msvc2019_64 -O C:\Qt
	 ```

	 This installs Qt to `C:\Qt\5.15.2\msvc2019_64`, which matches the default build script expectation. If you change that path or have Qt elsewhere, be sure to pass the new path via `-qt` (as described further below) or edit the build scripts.
	 
4. **PowerShell 5.1+** (Windows' default version is usually fine, but recommend using Windows Terminal for a nice experience)

### Quick start
From this repo's root you can simply run this:

```powershell
.\build.cmd
```

That will:
1. Build TileZed via `tiled/build.cmd`
2. Build WorldEd via `pzworlded/build.cmd`
3. Clean `release/`
4. Copy TileZed build to `release/TileZed`
5. Copy WorldEd build to `release/WorldEd`
6. Copy shared stuff to `release/Tiles` and `release/.editordata`

And that's pretty much it, you should have a complete build of both apps and the shared data in the correct locations, ready to go.

If you want advanced build options, use `.\build.cmd -help` or refer to all the stuff below.

### Build script options
Use lowercase flags with `build.cmd`.

Common options (applied to both submodules):

| Option | Meaning |
|---|---|
| `-clean` | Full rebuild in both submodules |
| `-symbols` | Keep `.pdb` files |
| `-verbose` | Show long compile commands |
| `-nosummary` | Hide wrapper summary line |
| `-nocolor` | Disable colorized wrapper output, in case you hate fun I guess |
| `-nocleanup` | Keep intermediate build outputs/artifacts |
| `-qt <path>` | Override Qt kit path (absolute) |
| `-vcvars <path>` | Override `vcvarsall.bat` path (absolute) |

Any unknown args are forwarded to both submodule projects' `build.cmd` scripts.

Monorepo-only options:

| Option | Meaning |
|---|---|
| `-logdir <path>` | Write separate logs to this folder (`tilezed-build.log`, `worlded-build.log`) |
| `-tilezedlog <path>` | Log path only for TileZed build |
| `-worldedlog <path>` | Log path only for WorldEd build |
| `-tilezedpath <path>` | Custom output path for TileZed build (used for release copy source) |
| `-worldedpath <path>` | Custom output path for WorldEd build (used for release copy source) |
| `-skipbuild` | Skip compile phase and only do release copy steps |
| `-skiprelease` | Build both tools but skip release-folder staging |

Examples:

```powershell
# Clean rebuild with logs and explicit Qt path
.\build.cmd -clean -logdir .\logs -qt C:\Qt\5.15.2\msvc2019_64

# Build only, no release staging
.\build.cmd -skiprelease

# Repackage existing output without recompiling
.\build.cmd -skipbuild

# Forward custom args to both submodule build scripts
.\build.cmd -clean -- -path D:\pztools\build-output
```

### Output layout
After a successful standard run, `release/` will look roughly like:

```text
release/
	TileZed/
	WorldEd/
	Tiles/
	.editordata/
```

### Build issues
If you're even an inexperienced dev, the .cmd should be enough to get you going, but if it's not I might be able to assist on Discord or in a GitHub issue to support some edge cases or unexpected behavior. 

If you're an advanced user, hopefully the scripts themselves are a good enough reference for what's going on (albeit messy, or redundant in some cases, but still hopefully more readable than a Makefile) and you should hopefully be able to figure something out for your configuration from delving through them.

You might also have luck with the .ps1 or .bat scripts. Those are mostly "lower" in the build process and kind of wrap each other in various ways so it filters out a lot of junk, allows for color output, etc. The idea is that you can pretty much ignore them though, if you've followed the above dependency steps correctly and your system isn't abnormal for some reason or another.
