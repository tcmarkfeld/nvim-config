function ColorMyPencils(color)
    color = color or "vscode"
    vim.cmd.colorscheme(color)

    --    vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
    --    vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
    vim.cmd("highlight clear Italic")
    vim.cmd("highlight LineNr guibg=none")
    vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
    vim.api.nvim_set_hl(0, "DiagnosticSignWarn", { bg = "none", fg = "#ECBE7B" })
    vim.api.nvim_set_hl(0, "LineNr", { fg = "#8A8A8A" }) -- Medium gray
    vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#FFD700", bold = true }) -- gold

    vim.api.nvim_set_hl(0, "HoverNormal", { bg = "#30343B", fg = "#E6E8EC" })
    vim.api.nvim_set_hl(0, "HoverBorder", { bg = "#30343B", fg = "#8296AF" })

    -- Let Tree-sitter distinguish Go control flow from declarations.
    vim.api.nvim_set_hl(0, "@lsp.type.keyword.go", {})
    vim.api.nvim_set_hl(0, "@keyword.coroutine.go", { link = "@keyword.repeat" })
    vim.api.nvim_set_hl(0, "@variable.go", { link = "@variable.member" })
    vim.api.nvim_set_hl(0, "@lsp.type.variable.go", { link = "@variable.go" })
    vim.api.nvim_set_hl(0, "@variable.parameter.go", { link = "@variable.go" })
    vim.api.nvim_set_hl(0, "@lsp.type.parameter.go", { link = "@variable.parameter.go" })
    vim.api.nvim_set_hl(0, "@module.go", { fg = "#B4B4EF" })
    vim.api.nvim_set_hl(0, "@lsp.type.namespace.go", { link = "@module.go" })
    vim.api.nvim_set_hl(0, "@lsp.typemod.function.definition.go", { bold = true })
    vim.api.nvim_set_hl(0, "@lsp.typemod.method.definition.go", { bold = true })

    -- Set the explorer apart from code like VS Code Dark Modern: darker sidebar and a visible divider.
    vim.api.nvim_set_hl(0, "WinSeparator", { fg = "#3c3c3c" })
    vim.api.nvim_set_hl(0, "NeoTreeWinSeparator", { fg = "#3c3c3c", bg = "#181818" })
    vim.api.nvim_set_hl(0, "NeoTreeNormal", { bg = "#181818" })
    vim.api.nvim_set_hl(0, "NeoTreeNormalNC", { bg = "#181818" })
    vim.api.nvim_set_hl(0, "NeoTreeEndOfBuffer", { fg = "#181818", bg = "#181818" })
    --   vim.cmd("highlight Italic gui=NONE cterm=NONE")
end

ColorMyPencils()
