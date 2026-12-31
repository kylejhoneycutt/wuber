# Rideshard

**Summoning portals, food and water delivery.** Warlock summons and Mage conjured food and water in WoW Forever: book in one click.

Rideshard is based on [Wuber](https://www.curseforge.com/wow/addons/wuber) 4.2.0 by Anita Lift, who made the addon, its design and its network. It is a separate project, not made or supported by Wuber's author. Players of both can book rides with each other. Run only one of the two at a time.

What Rideshard changed so far (2026-12-31): the name, its folder, player texts, commands (`/rideshard`), saved settings, the logo pictures, the update notices (only about Rideshard), the original author's special status and gold VIG marks (gone), and the links to the original website (gone). Settings from Wuber do not carry over by themselves.

Rideshard is a World of Warcraft addon that lets you call a summon the way you would call a ride. It shows which Warlocks are online, where they are and what they charge, and you book one with a click. Warlocks can drive too: the Drive tab runs a queue, invites riders, opens the trade for the fare and keeps a small ledger.

Summons are paid for in game gold between players; Rideshard never takes or moves gold by itself. By default it sends two kinds of whispers without a click: one back to somebody who asks for a summon in public chat while you are open as a driver, and one thank-you to your driver after a ride. Both can be switched off in Settings.

## For players
Read the [player guide](docs/PLAYER-GUIDE.md).

In game, type `/rideshard` (or `/ride`) to open Rideshard. Useful subcommands: `/rideshard advanced` (Simple/Advanced mode), `/rideshard drive`, `/rideshard price`, `/rideshard ping`, `/rideshard map`, `/rideshard minimap`, `/rideshard status`, `/rideshard tips`, `/rideshard why`, `/rideshard updates`, `/rideshard bug`, `/rideshard test`, and `/rideshard emblem`.

In Settings under Window, the `Theme` control switches the Rideshard window live without `/reload` (`Classic`, `Daylight`, `Night`, `Fel`).

## Install
1. Get a release zip. (Rideshard has no CurseForge page yet.)
2. Unzip so that the folder `Rideshard` sits inside your game's `Interface\AddOns` folder.
3. Start the game, tick Rideshard on the AddOns list and type `/rideshard`.

To run from a clone of this repository, copy (or link) the `Rideshard` folder from the repository into `Interface\AddOns`.

## Run the checks
Wuber has a fake copy of the game's API, so the whole addon is tested without starting the game.

You need Lua 5.1 (not LuaJIT; the tests rely on 5.1's table order), Python 3, and Git Bash on Windows. See [docs/RUNNING-TESTS.md](docs/RUNNING-TESTS.md) for setup, what a pass looks like and where failures are written.

    lua5.1 tools/check.lua                       # syntax, globals and bytecode
    lua5.1 tests/run.lua "<text>"                # only tests whose name contains the text
    lua5.1 tests/run.lua                         # every test (serial)
    WUBER_LUA=lua5.1 bash tools/suite-par.sh .   # the whole suite in parallel shards
    lua5.1 tools/layout-check.lua                # screens: nothing clipped or covered
    python scrub-check.py . --patterns scrub-patterns.public.txt   # no personal data in the tree
    python test_scrub_check.py                   # tests for the scrub checker itself

## Layout
- `Wuber/`: the addon (Core, Net, Drive, UI, FX, Theme, Media).
- `tests/`: the fake game (tests/harness.lua) and the tests.
- `tools/`: checks and the scripts that draw the textures.
- `lab/`: an in-game test addon for what only the real game can show (the addon itself never mentions it).
- `brand/`: logo art (not shipped in the addon).
- `streamer-kit/`: OBS scenes, overlays and guides for players who stream with Wuber (not part of the addon; see its README).
- `ARCHITECTURE.md`: what each file does and what it may use.
- `AGENTS.md`, `ROLES.md`, `CODE-RULES.md`: how a person or an AI assistant should work in this repository.

## Contributing
Work is tracked in the Issues tab. Open a branch, make the change with a test, open a pull request. Any new words that players see need the maintainer's approval first. See CONTRIBUTING.md.

## Credits
Font: Inter (SIL Open Font License 1.1). The Wuber logo in `brand/` is by Anita Lift and is not used by Rideshard. Arcane effects pack: six pieces from the Google pack and three from the Claude pack, rendered with Blender (see docs/FX-REPORT.md).

## Licence
GNU General Public License, version 3 only (GPL-3.0-only; see LICENSE). Releases tagged before this change stay under the MIT License. Inter fonts are under the SIL Open Font License; the art and logo are not relicensed (see NOTICE and docs/THIRD-PARTY.md).
World of Warcraft is a trademark of Blizzard Entertainment; Rideshard is not affiliated with Blizzard.
