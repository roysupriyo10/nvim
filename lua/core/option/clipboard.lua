-- In tmux, whoever is attached now may sit at another desktop than the one this was started
-- from: its display is still in the environment, and a yank would go there. rpaste finds the
-- clipboard of the client that is attached.
if vim.env.TMUX and vim.fn.executable("rpaste") == 1 then
	local copy, paste = { "rpaste", "copy" }, { "rpaste", "client-text" }
	vim.g.clipboard = {
		name = "rpaste",
		copy = { ["+"] = copy, ["*"] = copy },
		paste = { ["+"] = paste, ["*"] = paste },
	}
	return
end
