-- Bug hunt wave 4 promises for UI.Commands (Rideshard/UI/Commands.lua).
-- Prefix: b7commands.
return function(Hunt)
	local function ui(ctx)
		local K = ctx:mod("UI.Kit")
		return K and K.ui or {}
	end
	local function shown(ctx)
		local UI = ctx.W.UI
		return type(UI.IsShown) == "function" and UI.IsShown() == true
	end
	local function inCombat(ctx) return ctx.me.player.combat and true or false end
	local function onScreen(ctx) return table.concat(ctx:texts(), " | ") end
	local function lastChat(ctx)
		local lines = ctx.me.chatLines or {}
		return tostring(lines[#lines] or "")
	end
	local function chatHas(ctx, fromIdx, pat)
		local lines = ctx.me.chatLines or {}
		for i = fromIdx + 1, #lines do
			if tostring(lines[i]):find(pat, 1, true) then return true end
		end
		return false
	end

	Hunt.promise{
		id = "b7commands.wuber_toggles_window",
		area = "Commands",
		text = "Typing /rideshard opens the Rideshard window when closed and closes it when open.",
		source = "Rideshard/UI/Commands.lua:41-48,583-584",
		kind = "scenario",
		needs = { phone = "closed" },
		when = function(sit) return sit.combat ~= "before" end,
		check = function(ctx)
			if inCombat(ctx) then ctx:na("in combat") end
			if shown(ctx) then ctx:na("window already open") end
			ctx.me:slash("/rideshard")
			ctx:note("/rideshard to open")
			ctx:advance(1.0)
			if not shown(ctx) then
				ctx:fail("Typing /rideshard when closed did not open the Rideshard window.", onScreen(ctx))
			end
			ctx.me:slash("/rideshard")
			ctx:note("/rideshard to close")
			ctx:advance(0.8)
			if shown(ctx) then
				ctx:fail("Typing /rideshard when open did not close the Rideshard window.", onScreen(ctx))
			end
		end,
	}

	Hunt.promise{
		id = "b7commands.ride_alias_toggles",
		area = "Commands",
		text = "Typing /ride opens the Rideshard window when closed and closes it when open.",
		source = "Rideshard/UI/Commands.lua:583-584,677",
		kind = "scenario",
		needs = { phone = "closed" },
		when = function(sit) return sit.combat ~= "before" end,
		check = function(ctx)
			if inCombat(ctx) then ctx:na("in combat") end
			if shown(ctx) then ctx:na("window already open") end
			ctx.me:slash("/ride")
			ctx:note("/ride to open")
			ctx:advance(1.0)
			if not shown(ctx) then
				ctx:fail("Typing /ride when closed did not open the Rideshard window.", onScreen(ctx))
			end
			ctx.me:slash("/ride")
			ctx:note("/ride to close")
			ctx:advance(0.8)
			if shown(ctx) then
				ctx:fail("Typing /ride when open did not close the Rideshard window.", onScreen(ctx))
			end
		end,
	}

	Hunt.promise{
		id = "b7commands.help_opens_settings",
		area = "Commands",
		text = "Typing /rideshard help opens the Rideshard Settings screen.",
		source = "Rideshard/UI/Commands.lua:51-58,613",
		kind = "scenario",
		needs = { phone = "closed", tipsOn = "off" },
		when = function(sit) return sit.combat ~= "before" end,
		check = function(ctx)
			if inCombat(ctx) then ctx:na("in combat") end
			ctx.me:slash("/rideshard help")
			ctx:note("/rideshard help")
			ctx:advance(2.0)
			if not (shown(ctx) and ui(ctx).settingsOpen) then
				ctx:fail("Typing /rideshard help did not open Settings.", onScreen(ctx))
			end
		end,
	}

	Hunt.promise{
		id = "b7commands.unknown_word_opens_settings",
		area = "Commands",
		text = "Typing an unknown /rideshard subcommand opens the Rideshard Settings screen.",
		source = "Rideshard/UI/Commands.lua:612-614",
		kind = "scenario",
		needs = { phone = "closed", tipsOn = "off" },
		when = function(sit) return sit.combat ~= "before" end,
		check = function(ctx)
			if inCombat(ctx) then ctx:na("in combat") end
			ctx.me:slash("/rideshard xyzzy")
			ctx:note("/rideshard xyzzy")
			ctx:advance(2.0)
			if not (shown(ctx) and ui(ctx).settingsOpen) then
				ctx:fail("Typing an unknown /rideshard subcommand did not open Settings.", onScreen(ctx))
			end
		end,
	}

	Hunt.promise{
		id = "b7commands.advanced_toggles_mode",
		area = "Commands",
		text = "Typing /rideshard advanced toggles Advanced mode and prints the new state in chat.",
		source = "Rideshard/UI/Commands.lua:603-605",
		kind = "scenario",
		check = function(ctx)
			local before = ctx.W.Advanced() and true or false
			local n = #(ctx.me.chatLines or {})
			ctx.me:slash("/rideshard advanced")
			ctx:note("/rideshard advanced")
			ctx:advance(0.3)
			local after = ctx.W.Advanced() and true or false
			if after == before then
				ctx:fail("Typing /rideshard advanced did not toggle Advanced mode.", "before=" .. tostring(before))
			end
			if not chatHas(ctx, n, "Advanced mode: " .. (after and "on" or "off") .. ".") then
				ctx:fail("Typing /rideshard advanced did not print the new Advanced mode state.", lastChat(ctx))
			end
		end,
	}

	Hunt.promise{
		id = "b7commands.map_toggles_setting",
		area = "Commands",
		text = "Typing /rideshard map toggles Drivers on the world map and prints the new state in chat.",
		source = "Rideshard/UI/Commands.lua:246-253,591-592",
		kind = "scenario",
		check = function(ctx)
			local db = ctx.W.db or ctx.W.InitDB()
			local before = db.mapPins and true or false
			local n = #(ctx.me.chatLines or {})
			ctx.me:slash("/rideshard map")
			ctx:note("/rideshard map")
			ctx:advance(0.3)
			local after = db.mapPins and true or false
			if after == before then
				ctx:fail("Typing /rideshard map did not toggle mapPins.", "before=" .. tostring(before))
			end
			if not chatHas(ctx, n, "Drivers on the world map: " .. (after and "on" or "off") .. ".") then
				ctx:fail("Typing /rideshard map did not print the new setting state.", lastChat(ctx))
			end
		end,
	}

	Hunt.promise{
		id = "b7commands.minimap_toggles_setting",
		area = "Commands",
		text = "Typing /rideshard minimap toggles the Minimap button setting and prints the new state in chat.",
		source = "Rideshard/UI/Commands.lua:246-253,593-594",
		kind = "scenario",
		check = function(ctx)
			local db = ctx.W.db or ctx.W.InitDB()
			local before = db.minimapHidden and true or false
			local n = #(ctx.me.chatLines or {})
			ctx.me:slash("/rideshard minimap")
			ctx:note("/rideshard minimap")
			ctx:advance(0.3)
			local after = db.minimapHidden and true or false
			if after == before then
				ctx:fail("Typing /rideshard minimap did not toggle minimapHidden.", "before=" .. tostring(before))
			end
			local shownOn = not after
			if not chatHas(ctx, n, "Minimap button: " .. (shownOn and "on" or "off") .. ".") then
				ctx:fail("Typing /rideshard minimap did not print the new Minimap button state.", lastChat(ctx))
			end
		end,
	}

	Hunt.promise{
		id = "b7commands.updates_on_and_off",
		area = "Commands",
		text = "Typing /rideshard updates off and /rideshard updates on sets updateNotes and prints the new state.",
		source = "Rideshard/UI/Commands.lua:208-216,606-607",
		kind = "scenario",
		check = function(ctx)
			local db = ctx.W.db or ctx.W.InitDB()
			local n = #(ctx.me.chatLines or {})
			ctx.me:slash("/rideshard updates off")
			ctx:advance(0.2)
			if db.updateNotes ~= false or not chatHas(ctx, n, "Update notes: off.") then
				ctx:fail("Typing /rideshard updates off did not turn update notes off.", lastChat(ctx))
			end
			n = #(ctx.me.chatLines or {})
			ctx.me:slash("/rideshard updates on")
			ctx:advance(0.2)
			if db.updateNotes ~= true or not chatHas(ctx, n, "Update notes: on.") then
				ctx:fail("Typing /rideshard updates on did not turn update notes on.", lastChat(ctx))
			end
		end,
	}

	Hunt.promise{
		id = "b7commands.test_prints_summary",
		area = "Commands",
		text = "Typing /rideshard test prints how many self-test checks passed or failed.",
		source = "Rideshard/UI/Commands.lua:563-574,597-598",
		kind = "scenario",
		check = function(ctx)
			local n = #(ctx.me.chatLines or {})
			ctx.me:slash("/rideshard test")
			ctx:note("/rideshard test")
			ctx:advance(0.3)
			if not (chatHas(ctx, n, "checks passed.") or chatHas(ctx, n, "checks failed:")) then
				ctx:fail("Typing /rideshard test did not print a self-test summary.", lastChat(ctx))
			end
		end,
	}

	Hunt.promise{
		id = "b7commands.why_prints_status",
		area = "Commands",
		text = "Typing /rideshard why prints either that nothing is hidden or the list of hidden reasons.",
		source = "Rideshard/UI/Commands.lua:227-244,601-602",
		kind = "scenario",
		check = function(ctx)
			local n = #(ctx.me.chatLines or {})
			ctx.me:slash("/rideshard why")
			ctx:note("/rideshard why")
			ctx:advance(0.3)
			if not (chatHas(ctx, n, "Nothing is hidden right now.") or chatHas(ctx, n, "Hidden right now, and why:")) then
				ctx:fail("Typing /rideshard why did not print a hidden-reasons summary.", lastChat(ctx))
			end
		end,
	}

	Hunt.promise{
		id = "b7commands.price_rejects_below_min",
		area = "Commands",
		text = "Typing /rideshard price below the minimum fare rejects the change and keeps the previous fare.",
		source = "Rideshard/UI/Commands.lua:153-156,587-588",
		kind = "scenario",
		check = function(ctx)
			if ctx.W.Provider() then ctx:na("external provider sets price") end
			local c = ctx.W.Char()
			local before = c.price
			local n = #(ctx.me.chatLines or {})
			ctx.me:slash("/rideshard price 1s")
			ctx:note("/rideshard price 1s")
			ctx:advance(0.3)
			if c.price ~= before then
				ctx:fail("Typing /rideshard price 1s changed the fare below the minimum.", "after=" .. tostring(c.price))
			end
			if not chatHas(ctx, n, "The lowest fare on Rideshard is") then
				ctx:fail("Typing /rideshard price 1s did not explain the minimum fare.", lastChat(ctx))
			end
		end,
	}
end
