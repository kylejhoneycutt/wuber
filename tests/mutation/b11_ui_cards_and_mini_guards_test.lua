-- Mutation run guards for newest UI card and mini-console features:
-- Rideshard/UI/Moments.lua (#158), Rideshard/UI/Driver/Mini.lua (#227, #217),
-- Rideshard/UI/Coach.lua (#217), Rideshard/UI/WhatsNew.lua (#217), Rideshard/UI/Window.lua (#217).
-- Loaded by tests/run.lua with its helper table T.
local T = ...
local H, test, eq, ok = T.H, T.test, T.eq, T.ok

-- guards Rideshard/UI/Window.lua:765 (if cond negated: simpleNote is cleared without toast when Advanced mode is on)
test("mutation b11 window: simpler-now note is cleared without toast when Advanced mode is on", function()
	local w = T.newWorld()
	local c = T.rider(w, T.TESTCHAR, {
		saved = { Rideshard = { coach = true, advanced = true, newsSeen = "99.0.0", simpleNote = true } },
	})
	w:advance(15)
	local UI = c.W.UI
	UI.Toggle(true)
	w:advance(2)
	ok(not UI.ToastShowing(), "no simpler-now toast when Advanced mode is enabled")
	eq(c.W.db.simpleNote, nil, "simpleNote flag is cleared")
	T.clean(w)
end)
