-- Dev override for snipdex.nvim: nvdn gets ~/git/snipdex.nvim on its plugin
-- list, unloaded until NoetherVim requires it (that integration arrives in
-- the snippet redesign's Phase 5). Adds nothing in plain nvim.
return vim.g.noethervim_dev and { { "Chiarandini/snipdex.nvim", dev = true, lazy = true } } or {}
