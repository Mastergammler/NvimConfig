require("oil").setup({
    default_file_explorer = true,
    view_options = {
        show_hidden = true,
    },
    keymaps = {
        ["<C-->"] = { "actions.select", opts = { horizontal = true } },
        ["<C-h>"] = false,
        ["<C-l>"] = false,
    }
});
