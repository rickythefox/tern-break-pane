local tern = require("tern")

tern.command({
	id = "break_pane",
	title = "Break pane into a new tab",
	keys = { "ctrl+b>!" },
	run = function(cx)
		local pane = cx.session:focused()
		if not pane then return end

		-- A pane alone in its tab already has a tab of its own.
		local tab = cx.session:tab_of(pane)
		local count = 0
		for _, info in cx.session:panes() do
			if info.tab == tab then count += 1 end
		end
		if count < 2 then return end

		local _, err = cx.layout:move_to_new_tab(pane, nil, { focus = true })
		if err then cx:toast("error", "Cannot break pane", err) end
	end,
})
