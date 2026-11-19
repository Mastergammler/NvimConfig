local ffi = require("ffi")

local mdhlHeaderPath = vim.env.MD_HL_LIB_HEADER
local mdhlLibPath = vim.env.MD_HL_LIB

if not mdhlHeaderPath or mdhlHeaderPath == "" then
    vim.notify("MD_HL_LIB_HEADER env var not set", vim.log.levels.ERROR)
end

if not mdhlLibPath or mdhlLibPath == "" then
    vim.notify("MD_HL_LIB env var not set", vim.log.levels.ERROR)
end

local mdhlHeaderContent = assert(io.open(mdhlHeaderPath, "r"))
ffi.cdef(mdhlHeaderContent:read("*a"))
mdhlHeaderContent:close()

local lib = ffi.load(mdhlLibPath)

lib.init(16)

--[[local HL_MAP = {
    [tonumber(lib.HL_ARROW)] = "@character.special",
    [tonumber(lib.HL_ARROW_BIG)] = "@character.special",
    [tonumber(lib.HL_BLOCK)] = "@character.special",
    [tonumber(lib.HL_CODE_BLOCK)] = "@character.special",
    [tonumber(lib.HL_CODE_BLOCK_HIDE)] = "@character.special",
    [tonumber(lib.HL_COMMENT)] = "@character.special",
    [tonumber(lib.HL_CONCLUSION)] = "@character.special",
    [tonumber(lib.HL_CURSIVE)] = "@character.special",
    [tonumber(lib.HL_H1)] = "@character.special",
    [tonumber(lib.HL_H2)] = "@character.special",
    [tonumber(lib.HL_H3)] = "@character.special",
    [tonumber(lib.HL_H4)] = "@character.special",
    [tonumber(lib.HL_H5)] = "@character.special",
    [tonumber(lib.HL_HIDE_DEFAULT)] = "@character.special",
    [tonumber(lib.HL_HIDE_STRONG)] = "@character.special",
    [tonumber(lib.HL_LINK)] = "@character.special",
    [tonumber(lib.HL_LIST)] = "@character.special",
    [tonumber(lib.HL_MARKER)] = "@character.special",
    [tonumber(lib.HL_MARKER_HIDE)] = "@character.special",
    [tonumber(lib.HL_PROPERTY)] = "@character.special",
    [tonumber(lib.HL_STATEMENT)] = "@character.special",
    [tonumber(lib.HL_STATEMENT_STRONG)] = "@character.special",
    [tonumber(lib.HL_STRIKE)] = "@character.special",
    [tonumber(lib.HL_STRING)] = "@character.special",
    [tonumber(lib.HL_STRONG)] = "@character.special",
    [tonumber(lib.HL_TAG)] = "@character.special",
    [tonumber(lib.HL_TODO_CLOSED)] = "@character.special",
    [tonumber(lib.HL_TODO_OPEN)] = "@character.special",
}]]

local hl_defs = {
    MdHlHideDefault     = { fg = "#808080", ctermfg = 244 },
    MdHlHideStrong      = { fg = "#444444", ctermfg = 238 },
    MdHlCursive         = { fg = "#ffd787", ctermfg = 222, italic = true },
    MdHlStatement       = { fg = "#ffd787", ctermfg = 222 },
    MdHlArrowBig        = { fg = "#87afff", ctermfg = 111, bold = true },
    MdHlStrong          = { fg = "#ffafaf", ctermfg = 217, bold = true },
    MdHlString          = { fg = "#afd75f", ctermfg = 149 },
    MdHlTodoOpen        = { fg = "#5faf5f", ctermfg = 71 },
    MdHlTodoClosed      = { fg = "#5faf5f", ctermfg = 71, bg = "#005f5f", ctermbg = 23 },
    MdHlLink            = { fg = "#87afff", ctermfg = 111 },
    MdHlMarker          = { fg = "#080808", ctermfg = 232, bg = "#ffd787", ctermbg = 222, bold = true },
    MdHlMarkerHide      = { fg = "#ffd787", ctermfg = 222, bg = "#ffd787", ctermbg = 222, bold = true },
    MdHlStrike          = { strikethrough = true },
    MdHlCodeBlock       = { fg = "#a8a8a8", ctermfg = 248, bg = "#262626", ctermbg = 235 },
    MdHlCodeBlockHide   = { fg = "#6c6c6c", ctermfg = 242, bg = "#262626", ctermbg = 235 },
    MdHlH4              = { fg = "#ffafaf", ctermfg = 217 },
    MdHlH5              = { fg = "#ffd7d7", ctermfg = 224 },
    MdHlH3              = { fg = "#ff5f5f", ctermfg = 203 },
    MdHlComment         = { fg = "#767676", ctermfg = 243 },
    MdHlConclusion      = { fg = "#ffd787", ctermfg = 222, bg = "#875fd7", ctermbg = 98 },
    MdHlH1              = { fg = "#ff5f5f", ctermfg = 203, bg = "#5f0000", ctermbg = 52, underline = true },
    MdHlTag             = { fg = "#ff5f5f", ctermfg = 203, bg = "#5f0000", ctermbg = 52 },
    MdHlH2              = { fg = "#ff5f5f", ctermfg = 203, underline = true },
    MdHlList            = { fg = "#ffd7ff", ctermfg = 225, bold = true },
    MdHlArrow           = { fg = "#d7afd7", ctermfg = 182 },
    MdHlStatementStrong = { fg = "#ffd787", ctermfg = 222, bg = "#875fd7", ctermbg = 98, bold = true },
    MdHlBlock           = { fg = "#ffd787", ctermfg = 222 },
    MdHlProperty        = { fg = "#afafff", ctermfg = 147 },
}

for group, opts in pairs(hl_defs) do
    vim.api.nvim_set_hl(0, group, opts)
end

local HL_MAP = {
    [tonumber(lib.HL_ARROW)]            = "MdHlArrow",
    [tonumber(lib.HL_ARROW_BIG)]        = "MdHlArrowBig",
    [tonumber(lib.HL_BLOCK)]            = "MdHlBlock",
    [tonumber(lib.HL_CODE_BLOCK)]       = "MdHlCodeBlock",
    [tonumber(lib.HL_CODE_BLOCK_HIDE)]  = "MdHlCodeBlockHide",
    [tonumber(lib.HL_COMMENT)]          = "MdHlComment",
    [tonumber(lib.HL_CONCLUSION)]       = "MdHlConclusion",
    [tonumber(lib.HL_CURSIVE)]          = "MdHlCursive",
    [tonumber(lib.HL_H1)]               = "MdHlH1",
    [tonumber(lib.HL_H2)]               = "MdHlH2",
    [tonumber(lib.HL_H3)]               = "MdHlH3",
    [tonumber(lib.HL_H4)]               = "MdHlH4",
    [tonumber(lib.HL_H5)]               = "MdHlH5",
    [tonumber(lib.HL_HIDE_DEFAULT)]     = "MdHlHideDefault",
    [tonumber(lib.HL_HIDE_STRONG)]      = "MdHlHideStrong",
    [tonumber(lib.HL_LINK)]             = "MdHlLink",
    [tonumber(lib.HL_LIST)]             = "MdHlList",
    [tonumber(lib.HL_MARKER)]           = "MdHlMarker",
    [tonumber(lib.HL_MARKER_HIDE)]      = "MdHlMarkerHide",
    [tonumber(lib.HL_PROPERTY)]         = "MdHlProperty",
    [tonumber(lib.HL_STATEMENT)]        = "MdHlStatement",
    [tonumber(lib.HL_STATEMENT_STRONG)] = "MdHlStatementStrong",
    [tonumber(lib.HL_STRIKE)]           = "MdHlStrike",
    [tonumber(lib.HL_STRING)]           = "MdHlString",
    [tonumber(lib.HL_STRONG)]           = "MdHlStrong",
    [tonumber(lib.HL_TAG)]              = "MdHlTag",
    [tonumber(lib.HL_TODO_CLOSED)]      = "MdHlTodoClosed",
    [tonumber(lib.HL_TODO_OPEN)]        = "MdHlTodoOpen",
}

local mdhlns = vim.api.nvim_create_namespace("mdhl")

local function highlight_buffer(bufnr)
    -- Get all lines from the buffer and join them
    local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
    local text = table.concat(lines, "\n")

    -- Call your C parser
    local list = lib.parse_md_highlights(text, #text)

    -- Clear old highlights in this namespace
    vim.api.nvim_buf_clear_namespace(bufnr, mdhlns, 0, -1)

    --print("applying", list.count, "highlights")

    -- Apply new highlights via extmarks
    for i = 0, tonumber(list.count) - 1 do
        local sec = list.sections[i]
        local styleNumber = tonumber(sec.style_id)
        local hl_group = HL_MAP[styleNumber]

        --print("Group:", i, "for id", styleNumber, "::", hl_group)

        -- TODO: add style_flags stuff
        if hl_group then
            vim.api.nvim_buf_set_extmark(bufnr, mdhlns, sec.start_line - 1, sec.start_col - 1, {
                end_row = sec.end_line - 1,
                end_col = sec.end_col - 1,
                hl_group = hl_group,
                -- Optional: high priority ensures it overrides default syntax
                priority = 200,
            })
        end
    end
end

return {
    highlight_buffer = highlight_buffer
}
