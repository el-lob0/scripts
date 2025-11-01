-- timer command. Requires `play-timer` (efogdev/mpris-timer) 
-- ~/nvim/.config/options.lua 
vim.api.nvim_create_user_command("StartTimer", function(opts)
  -- Expect something like: :StartTimer 10m "Tea"
  local args = opts.fargs
  if #args < 1 then
    print("Usage: :StartTimer <duration> [title]")
    return
  end

  local duration_str = args[1]
  local title = args[2] or "Timer"

  -- Convert duration to seconds
  local time_in_seconds = 0
  local num, unit = duration_str:match("(%d+)(%a)")
  num = tonumber(num)
  if unit == "s" then
    time_in_seconds = num
  elseif unit == "m" then
    time_in_seconds = num * 60
  elseif unit == "h" then
    time_in_seconds = num * 3600
  else
    print("Invalid time format! Use s, m, or h (e.g. 10m, 30s, 1h)")
    return
  end

  -- Build and run shell command
  local cmd = string.format('play-timer -title "%s" -ui=0 -start %d', title, time_in_seconds)
  vim.fn.jobstart(cmd, { detach = true })
  print(string.format("⏳ Timer started: %s (%ds)", title, time_in_seconds))
end, {
  nargs = "+", -- one or more arguments
  complete = nil,
})
