# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

Wuber is a World of Warcraft: Forever addon (Interface 16001, Lua 5.1) that treats a Warlock summon like a ride: riders see online Warlocks and request one, drivers summon and are paid in the trade window.

## Read first

- `AGENTS.md`: the hard rules, the testing gate, releases and git. Before you push, "Testing gate" and "Releases" matter most: nothing merges, tags or ships without the maintainer's yes.
- `CODE-RULES.md`, in full, before touching or testing code: Lua limits, taint, message senders, several game windows, secure-button tests.
- `.agents/skills/wow-addon-workflow/SKILL.md` before building, fixing, reviewing or pushing. `ROLES.md` has the limits of each role.

Where documents disagree about what to run before a pull request, `AGENTS.md` is current; `docs/RUNNING-TESTS.md` still describes older gates.

## This is a fork

The original author ended development at 4.2.0, and this repository is maintained separately. "The maintainer" in the documents now means this fork's owner. Some things still belong to the original project; ask before relying on or changing them:

- `X-Curse-Project-ID` in `Wuber/Wuber.toc` is the original CurseForge project. Publishing a `v*` GitHub release runs `.github/workflows/addon-hosts.yml`, which uploads to that project when a `CF_API_KEY` secret is set.
- `W.CREATOR` and `W.SEED_FOUNDERS` (`Wuber/Core/Base.lua`) name the original author's characters, and `Mod.PUBLIC` (`Wuber/Core/Proof.lua`) is the original author's public key, so new VIG proofs need that author's private key.
- `.github/CODEOWNERS`, the README, `site/` and several tools point at `WuberAddon`, wuber.io and the original Discord.
- The logo and wordmark are not under the GPL (`NOTICE`).
- The fork has no release tags, so tests that compare with an old release print `SKIP ... no v2.9.30 in this clone`.

## Commands

Run from the repository root with Lua 5.1, never LuaJIT. On Debian or Ubuntu: `apt-get install lua5.1`, and set `WUBER_LUA=lua5.1` for the shell tools. Windows setup is in `AGENTS.md`.

```bash
lua5.1 tools/check.lua                               # static checks, after every change
lua5.1 tests/run.lua "map pins"                      # tests whose name contains the text
lua5.1 tests/run.lua --files=core/registry_test      # one test file, path under tests/ without .lua
lua5.1 tools/tests-for.lua --run <files>             # tests that cover the given files
lua5.1 tools/layout-check.lua --quick --screen home  # one screen at fewer window sizes, while working
lua5.1 tools/layout-check.lua --screen home          # one screen at every size: needed for a UI change, takes minutes
python3 scrub-check.py . --patterns scrub-patterns.public.txt   # no personal data in the tree
bash tools/pr-checks.sh .                            # the gate before a pull request; it picks its own mode
```

There is no build step: the game loads `Wuber/` as it is, so copy or link that folder into `Interface\AddOns`. Release zips come from `tools/release.sh` (`docs/RELEASING.md`).

The full suite has over 20,000 tests. It, the whole layout check and the languages pass run on GitHub; run them locally only when the maintainer asks.

## Architecture

`ARCHITECTURE.md` is about 250 KB. Read its introduction (up to `BEGIN GENERATED`), then search it for a screen, event or function name and open only that module and the test on its `Test:` line. It is generated from the header block of each module by `tools/map.lua`, so keep those headers true and don't edit the generated part.

- **Load order is dependency order.** `Wuber/Wuber.toc` loads Core, Net, Theme and FX, UI, Drive, UI/Driver, then Eats and Stow with their screens, then Features. Handlers of one event run in this order, so moving a file can change behaviour.
- **Modules** register with `W.Module("Net.Rides", { deps })`. Functions from earlier modules are bound at load; later modules are called at run time through `W.Mod("Area.Name")`.
- **Events:** `W.On` for game events, `W.Listen` and `W.Fire` for Wuber's own bus, `W.OnLogin` for start-up work.
- **No server.** Clients find each other through a chat channel, whispers and addon messages (`Net/`), under strict sending limits listed in `docs/POLITE-SENDING.md`.
- **Rider flow:** `UI.Rider.Home`, `Confirm`, `Ride`, `Done`, driven by `Net.Rides`.
- **Driver flow:** `Drive.Chat` and `Drive.Queue` take requests, `Drive.Service` runs the job, `Drive.Trade` sees the payment. `Drive/` is the engine and has no screens; those are in `UI/Driver/`.
- **Eats** is Mage food and water delivery. **Stow** is a collecting game that sends nothing. Each has a code switch (`Eats/Switch.lua`, `Stow/Core.lua`).
- **New features** go in one folder, `Wuber/Features/<Name>/` (`docs/FEATURES.md`).
- **Tests run against a fake game,** `tests/harness.lua`, which loads the addon from the TOC and simulates several players. It is a model: a UI fix is not proven until someone has seen it in the real game. `tests/README.md` explains how to write a test.
