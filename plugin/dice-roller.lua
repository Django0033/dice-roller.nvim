math.randomseed(os.time() + vim.fn.getpid())

local function get_dice()
    return {
        '1d4',
        '1d6',
        '1d8',
        '1d10',
        '1d12',
        '1d20',
        '1d100',
    }
end

-- Create a Vim command to call the Lua function.
vim.api.nvim_create_user_command(
    "Roll",
    function(opts)
        require('dice-roller').dice_roll(opts.args)
    end,
    {
        nargs = 1,
        complete = get_dice,
        desc = "Roll a specified number of dice (e.g., '1d20')",
    }
)
