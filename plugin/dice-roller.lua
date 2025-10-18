
-- Create a Vim command to call the Lua function.
vim.api.nvim_create_user_command(
    "Roll",
    function(opts)
        require('dice-roller').dice_roll(opts.args)
    end,
    {
        nargs = 1,
        desc = "Roll a specified number of dice (e.g., '1d20')"
    }
)
