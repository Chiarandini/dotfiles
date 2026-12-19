-- Archive the task's metadata + output on completion.
-- Paired with lua/configs/overseer-history.lua.

return {
	desc = "Archive task metadata + captured output to disk on completion",
	constructor = function()
		return {
			on_complete = function(_, task, status)
				pcall(function()
					require("configs.overseer-history").archive(task, status)
				end)
			end,
		}
	end,
}
