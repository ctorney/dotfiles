
-- Register before vim.pack.add() to build on installation and updates.
vim.api.nvim_create_autocmd("PackChanged", {
    group = vim.api.nvim_create_augroup("TelescopeFzfBuild", { clear = true }),
    callback = function(ev)
        if ev.data.spec.name == "telescope-fzf-native.nvim"
            and (ev.data.kind == "install" or ev.data.kind == "update") then
            local result = vim.system(
                { "make" },
                { cwd = ev.data.path, text = true }
            ):wait()
            assert(result.code == 0, result.stderr)
        end
    end,
})

vim.pack.add({
    "https://github.com/nvim-lua/plenary.nvim",
    "https://github.com/nvim-telescope/telescope.nvim",
    "https://github.com/nvim-telescope/telescope-fzf-native.nvim",
    "https://github.com/nvim-telescope/telescope-file-browser.nvim",
})

local telescope = require("telescope")

telescope.setup({
    defaults = {
        sorting_strategy = "ascending",
        layout_strategy = "horizontal",
        layout_config = {
            prompt_position = "top",
        },
    },
    extensions = {
        file_browser = {
            hijack_netrw = true,
        },
    },
})

telescope.load_extension("fzf")
telescope.load_extension("file_browser")

local builtin = require("telescope.builtin")

vim.keymap.set("n", "<leader>ff", builtin.find_files,
    { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", builtin.live_grep,
    { desc = "Live grep" })
vim.keymap.set("n", "<leader>fb", builtin.buffers,
    { desc = "Buffers" })
vim.keymap.set("n", "<leader>fe", function()
    telescope.extensions.file_browser.file_browser({
        path = "%:p:h",
        select_buffer = true,
    })
end, { desc = "Browse current file's directory" })

vim.keymap.set("n", "<leader>fs", builtin.lsp_document_symbols,
    { desc = "Document symbols" })
vim.keymap.set("n", "<leader>fS", builtin.lsp_dynamic_workspace_symbols,
    { desc = "Search workspace symbols" })

