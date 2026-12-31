-- What Rideshard ships with (opts.shipped: none of the older tests' stand-ins, tests/harness.lua): no player has a special place in the
-- network, nobody can have a VIG mark, no text sends a player to the original Wuber's website, and the two addons' versions are apart.
local T = ...
local test, eq, ok = T.test, T.eq, T.ok

local function client(name)
	local w = T.newWorld({ realm = T.H.FOUNDER_REALM })
	local r = T.rider(w, name or T.TESTCHAR, { shipped = true })
	T.settle(w)
	return w, r, r.W
end

test("no author status: no founders, none asked first, none whispered, and playing the author's character gives nothing", function()
	local w, _, W = client()
	eq(next(W.CREATOR), nil, "no names") eq(#W.SEED_FOUNDERS, 0, "none in the starter list")
	for _, name in ipairs({ T.ANITA, "Farra Way", "Hayley Cab", "Wuber Rocks" }) do
		eq(W.IsFounder(name), false, name) eq(W.IsSeed(name), false, name .. ": not a starter name")
	end
	eq(#T.msgs(w, "Q", T.TESTCHAR, "WHISPER"), 0, "nobody is whispered at login")
	T.clean(w)
	local w2, _, W2 = client(T.ANITA)
	eq(W2.AmFounder(), false, "not even on that character")
	T.clean(w2)
end)

test("no author status: no VIG mark can be made, taken or asked for", function()
	local w, _, W = client()
	eq(W.VigOn(), false) eq(W.VigFlag(), nil)
	eq(W.ProofCheck("1." .. ("A"):rep(171), T.TESTCHAR), false, "every proof is refused")
	eq(W.UnlockVig("1." .. ("A"):rep(171)), false)
	T.clean(w)
end)

test("versions apart: a Rideshard says a.b.c-rs, an original Wuber's plain number is no news, a newer Rideshard is", function()
	local w, _, W = client()
	eq(W.WireVersion(), W.VERSION .. "-rs") ok(W.VerAtLeast(W.WireVersion(), W.VERSION), "read as its number")
	eq(W.ParseVersion(W.WireVersion()), nil, "the original Wuber's strict parse ignores it")
	W.VERSION = "4.2.0"
	for _, k in ipairs({ T.ANITA, T.BOB, T.BEA, T.CAL }) do eq(W.HeardWireVersion(W.Key(k), "4.3.0"), false, k .. " with Wuber") end
	eq(W.HeardWireVersion(W.Key(T.BOB), "4.3.0-dev"), false, "a test build")
	eq(W.NewerVersion(), nil, "nothing said")
	eq(W.HeardWireVersion(W.Key(T.ANITA), "4.3.0-rs"), true) eq(W.NewerVersion(), nil, "one player alone, whoever it is")
	eq(W.HeardWireVersion(W.Key(T.BOB), "4.3.0-rs"), true) eq(W.NewerVersion(), "4.3.0", "two players")
	T.clean(w)
end)

test("no author status: no shipped text or code names the original website", function()
	local p = assert(io.popen('git -C "' .. T.dir .. '/.." grep -l -i -F --untracked "wuber.io" -- Rideshard'))
	local hit = p:read("*a") p:close()
	eq(hit, "")
end)
