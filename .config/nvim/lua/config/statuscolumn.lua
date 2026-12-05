local gutter_format = {}

function gutter_format.get()
	local current_window = vim.g.statusline_winid
	local line_number = vim.v.lnum
	local virtual_number = vim.v.virtnum

	-- virtual lines: don't display a number, but keep the alignment
	if virtual_number < 0 then
		return "%s%="
	end

	-- screen row of the cursor, and screen row of the row being drawn
	local cursor = vim.api.nvim_win_get_cursor(current_window)
	local cursor_row = vim.fn.screenpos(current_window, cursor[1], cursor[2] + 1).row
	local row = vim.fn.screenpos(current_window, line_number, 1).row + virtual_number

	-- absolute number only on the first screen row of each line
	local abs = virtual_number == 0 and line_number or "|"
	local rel = math.abs(row - cursor_row)

	local hl = line_number == cursor[1] and "CursorLineNr" or "LineNr"

	local format_string = table.concat({
		"%s",
		"%=",
		-- "%#" .. hl .. "#", -- highlight color
		-- "%C ", -- for fold indentation guides.
		string.format("%2s", abs), -- absolute number
		string.format("%3s", rel) .. " ", -- relative screen number
	})

	return format_string
end

return gutter_format
