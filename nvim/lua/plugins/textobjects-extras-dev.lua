-- Dev override for textobjects-extras: nvdn loads ~/git/textobjects-extras.nvim.
-- Adds nothing in plain nvim, whose NoetherVim brings the plugin itself.
return vim.g.noethervim_dev and { { "Chiarandini/textobjects-extras.nvim", dev = true } } or {}
