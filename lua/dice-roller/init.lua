M = {}

-- Define the Lua function for a simple dice roll.
function M.dice_roll(dice_str)
    local num, sides = dice_str:match("^(%d+)d(%d+)$")
    if not num then
        vim.notify("Invalid dice roll format. Use e.g., '1d20'.", vim.log.levels.ERROR)
        return
    end
    num = tonumber(num)
    sides = tonumber(sides)

    local total = 0
    for _ = 1, num do
        local roll = math.random(1, sides)
        if num > 1 then
            local message = string.format('Rolled: %s', roll)
            vim.notify(message,vim.log.levels.INFO)
        end
        total = total + roll
    end

    local message = string.format("Roll: %s = %d", dice_str, total)
    vim.notify(message, vim.log.levels.INFO)
end

return M
