# First try in the real game

The automatic tests use a pretend game, so Rideshard needs a real one before its first release. Part 1 takes one character and about ten minutes. Part 2 needs a Warlock, two clickers and a rider.

Note the step number of anything that looks wrong. "Bug report" at the top of Settings gives you a text to copy.

## Set up

1. Copy the `Rideshard` folder from this branch into `Interface\AddOns` of WoW Forever.
2. Turn Wuber off on the AddOns list and Rideshard on. Never run both.
3. Close the game completely and start it again.
4. Type `/console scriptErrors 1`, so the game shows any error.

## Part 1: on your own

- [ ] 1. Log in. No error shows, and nothing opens by itself.
- [ ] 2. The AddOns list and the minimap button show the Rideshard name and picture. No Wuber logo and no green square (a missing picture) anywhere.
- [ ] 3. `/rideshard` opens the window, and so does `/ride`. Escape closes it.
- [ ] 4. Open Ride, Trips, Drive and Eats. Every text fits and says Rideshard, not Wuber.
- [ ] 5. In Settings, change one switch and type `/reload`. The switch keeps its new place.
- [ ] 6. In Settings, there is no "Send feedback" row. "Bug report" opens a text you can copy, and it names CurseForge, not wuber.io.
- [ ] 7. In the game's Key Bindings list, the Rideshard section is there, and a key you set opens the window.
- [ ] 8. With Ride open for two minutes on a busy realm, drivers appear, if any are open. None has a gold VIG mark.
- [ ] 9. Open the world map and talk to a flight master. No error and no "AddOn blocked" message.
- [ ] 10. Fight something with the window open. No error and no "AddOn blocked" message.

## Part 2: one real summon

- [ ] 11. The Warlock opens Drive with two clickers in the group, sets a price of 1g and opens. A rider with Rideshard sees them in the list within a minute or two.
- [ ] 12. The rider asks for the ride. The driver gets the request and the rider gets the group invite.
- [ ] 13. The big button summons the rider, and the rider's window follows each step.
- [ ] 14. The rider types the gold in the trade. Rideshard puts in nothing and accepts nothing by itself. Both sides count the ride as paid.
- [ ] 15. The driver gets one thank-you whisper, and the rider leaves the group.
- [ ] 16. Repeat steps 11 to 14 with a rider or a driver who still uses Wuber 4.2.0. Neither is told that a newer version is out.

## Worth trying if you can

- [ ] A Mage delivers food or water to a rider from the Eats tab.
- [ ] Any language other than English: the texts fit and say Rideshard.
