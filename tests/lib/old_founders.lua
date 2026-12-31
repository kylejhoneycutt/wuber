-- tests/lib/old_founders.lua: the older tests that check what the code does for a founder (W.CREATOR, W.SEED_FOUNDERS),
-- or how the "Send feedback" row works (UI.FEEDBACK_ON), which is hidden.
-- Rideshard has none: the original author's characters are out (tests/core/no_author_status_test.lua holds that). The code that would
-- serve some is still there, so for the names below the fake game always has the old founders and that row (tests/harness.lua), also in a run with
-- RIDESHARD_SHIPPED=1, which plays every other test without them, as the addon is. No new test belongs here.
local on = {}
for name in ([==[
Settings: advert and starter list toggles under Driving change what happens
announce: a driver whispers his D to the founders online at once and every 15 min; offline ones back off; never off-ruleset
bounce source: a founder's client passes on only drivers heard in the last 10 minutes
bounce source: a founder's client stops passing on a driver who closed or whose whisper bounced, until she is heard again
breakit Net.Update: a newer-version notice already waiting is not shown early by a second newer beacon
dec h: the founder's floating crown has no tooltip and takes no click
directory: opt-out respected; 30 days and 300 at most; a Q to a founder gets rotating names in a K
fga g2: with no realm named a founder's name heard on the channel is no founder, and no founder is whispered
fga g: a world naming the founders' EU PvE realm: the founder is crowned and her summon gold
flicker 2.6.5: a driver who stays open stays on a founder's list (no drop at 11 min and return at 15)
flicker 2.6.5: guard - a driver who closed without a word still leaves the list when she always did
fr g (HUNT-135): the newer version is told in one chat line, no pop-up; Help at the address says where to get it and how to turn the line off
hotfix keep seat (5): driver with working channel and peer hearing others never leaves
is_seed: matches every name of the ruleset's seed list by name, key and lower case
lists 2.6.5: the same for a founder on the founders' ruleset (the steps' driver)
locale k4 settings: German pills and rows take the room their words need
locale k4 settings: an English client keeps every width and position it had
marks kept: a driver known from a table only, whose proof is saved, is asked in the same turn as without it; gold only on their own word, and at once then
net.portal: FounderSummon: G's short caster name (Drive.Kitchen's W.Short) counts only for the ride's payee or driver
net.portal: FounderSummon: a genuine founder's ride is gold; arrival needs the game's own summoner
net.portal: FounderSummon: forged or doubtful founders stay violet
net.portal: FounderSummon: the founder's own cast; a CONFIRM_SUMMON fills W.ride.summonedBy
net.update: Settings - the read-only address at the end of Help; the footer line
net.update: a line that had to wait (the portal toast stays) is tried again
net.update: at most once a day per account; a still newer version may be told the same day
net.update: saved across a relog; cleared once this copy is up to date; junk cleared
net.update: shown once per session
net.update: the founder's beacon alone is trusted; saved small; one line in the own chat, no toast; nothing sent
net.update: the setting off - nothing told; /rideshard updates off saves it, on turns it back on
net.update: waits for the end of combat, of a ride, and of summoning
net.update: what was told today is not forgotten when the founder's word clears the saved version
no founder look: over the head, on a rider's screen and in the order a founder's character is a driver like the others
p242 r2a: H24-07: unfolded Help uses the whole unfolded pane, wraps again, scrolls to the end
p242 r2a: fold and unfold with Help open lays it out both ways
p242 r2a: folded Help is unchanged (360 wide, 16 margins)
r15 a: driver side - a Pioneer rider's queue row has the badge, its tooltip and menu header say so; raid rows too; a founder gets none
r28 REC-02: realm unknown after an earlier named login: a founder's summon is gold and the founder crowned
r28 REC-03: realm unknown after an earlier named login: the rider still has the founders as seed drivers
r47 l4: the founder's badge picker offers the Founder crown (name late)
r47 l4: the founder's badge picker offers the Founder crown (name ready)
r51 o: out of combat the note shows without a fight
r51 o: the note told of in a fight comes after it (steps of 1 s)
r51 o: the note told of in a fight comes after it (steps of 5 s)
r53 c: end to end, the driver card shows the Founder badge for Anita Lift when the rider's GUID is on 6947
r53 c: no realm named, GUID on a founders' server (6947): EU-PvE, founders crowned, remembered
r6 review #12: 'Anita Lift' on a US realm gets no crown or top glow from others; the founders' own window keeps it
rec: real: a founder's summon is gold when the realm is named (the reference for the pending test below)
rec: real: realm unknown: Rideshard knows no ruleset, its own founder character still counts (realm.name.empty71037)
rings rider: first contact order: seen names first, in a fresh random order; founders and starter names last
ruleset: parsed from the realm name; founders whispered only on EU-PvE; seeds by ruleset
run1 k: no GetRealmName, UnitFullName names the EU PvE realm: the ruleset is found, the founder crowned, the seeds listed
setshell data: Help's page has every sentence, the address and its two rows
starter list: 30 EU-PvE seeds + favs + heard -> favs & heard before seeds, <= 8 seeds kept, <= 2 per round
starter list: founders rank first on EU-PvE and are excluded off founder ruleset
starter list: no seeds -> exact order (founders, favourites, heard)
test build: a marked client does not take the founder's word alone (two different players are needed)
test build: a published (unmarked) founder still makes a 2.6.3 client trust the newer version
ui.feedback: Help has Got an idea? row in Simple and Advanced modes; clicking Send feedback opens the sheet
ui.feedback: typing and pressing Send saves {id, at, ver, text}, shows status, sends nothing, and is excluded from bug report
ui.settings.panel: BRIEF22 T2 a founder sees 'Founder (automatic)' in Your badge; others do not; it is not clickable
ui.settings.panel: E3b-06 - wide Help has no contents list, reads like folded Help (whole pane wide), Got an idea leads to Send feedback
ui.settings.panel: Help offers no idea to send where nothing would send it
v249 upgrade: a 2.4.8 copy hearing the founder's 2.4.9 beacon tells of it once
v249 upgrade: two real windows: the founder's 2.4.9 driver beacon reaches a 2.4.8 rider (told once) and a 2.4.9 rider (nothing)
v292 top ranks: over-head nameplate boundary 4999 vs 5000/99999, Reduce motion, combat/instance/precedence rules
v292 top ranks: rider row and Confirm card gold boundary (4999 white/muted vs 5000/99999 gold) and founder precedence
v3 typed name: not another driver's name, a founder's or a VIG's by letters that look like it
version two-digit: W.HeardVersion and W.NewerVersion trust newer two-digit releases and ignore prereleases
vig celebration: nothing over a VIG's own head during it or after, and the founder's crown never flickers
vig combat unlock: combat that interrupts the celebration leaves the founder's crown as it was and gives a VIG none
vig nameplates: priority, over head, own crown, and tooltip lines
vig part 1: proof check, spaces, saved for this character, silent wrong code
]==]):gmatch("[^\r\n]+") do on[name] = true end
return on
