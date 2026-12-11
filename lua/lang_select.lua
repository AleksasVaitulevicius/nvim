local M = {}

M.spelllang = function()
	local pickers = require("telescope.pickers")
	local finders = require("telescope.finders")
	local conf = require("telescope.config").values
	local actions = require("telescope.actions")
	local action_state = require("telescope.actions.state")

	local langs = {
		{ code = "en_gb", name = "English (United Kingdom)" },
		{ code = "lt", name = "Lithuanian" },
		{ code = "it", name = "Italian" },
	}

	pickers
		.new({}, {
			prompt_title = "Select Spell Language",
			finder = finders.new_table({
				results = langs,
				entry_maker = function(entry)
					return {
						value = entry.code,
						display = entry.name,
						ordinal = entry.name .. " " .. entry.code,
					}
				end,
			}),
			sorter = conf.generic_sorter({}),
			attach_mappings = function(prompt_bufnr)
				actions.select_default:replace(function()
					local selection = action_state.get_selected_entry()
					if not selection then
						return
					end

					actions.close(prompt_bufnr)

					vim.opt.spelllang = selection.value
					vim.opt_local.spell = true

					vim.notify("Spell language: " .. selection.display)
				end)

				return true
			end,
		})
		:find()
end

return M
