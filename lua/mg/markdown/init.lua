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

-- 16 is not enough for 4Kb file
-- 32 is not enough for 10KB files (which there are a few)
lib.init(64)

local hl_defs = {
    MdHlHideDefault          = { fg = "#808080", ctermfg = 244 },
    MdHlHideStrong           = { fg = "#444444", ctermfg = 238 },
    MdHlCursive              = { fg = "#ffd787", ctermfg = 222, italic = true },
    MdHlStatement            = { fg = "#ffd787", ctermfg = 222 },
    MdHlArrowBig             = { fg = "#87afff", ctermfg = 111, bold = true },
    MdHlStrong               = { fg = "#ffafaf", ctermfg = 217, bold = true },
    MdHlString               = { fg = "#afd75f", ctermfg = 149 },
    MdHlTodoOpen             = { fg = "#5faf5f", ctermfg = 71 },
    MdHlTodoClosed           = { fg = "#5faf5f", ctermfg = 71, bg = "#005f5f", ctermbg = 23 },
    MdHlLink                 = { fg = "#87afff", ctermfg = 111 },
    MdHlMarker               = { fg = "#080808", ctermfg = 232, bg = "#ffd787", ctermbg = 222, bold = true },
    MdHlMarkerHide           = { fg = "#ffd787", ctermfg = 222, bg = "#ffd787", ctermbg = 222, bold = true },
    MdHlStrike               = { strikethrough = true },
    MdHlCodeBlock            = { fg = "#a8a8a8", ctermfg = 248, bg = "#262626", ctermbg = 235 },
    MdHlCodeBlockHide        = { fg = "#6c6c6c", ctermfg = 242, bg = "#262626", ctermbg = 235 },
    MdHlH4                   = { fg = "#ffafaf", ctermfg = 217 },
    MdHlH5                   = { fg = "#ffd7d7", ctermfg = 224 },
    MdHlH3                   = { fg = "#ff5f5f", ctermfg = 203 },
    --MdHlCommentBlock    = { fg = "#767676", ctermfg = 243 },
    MdHlCommentBlock         = { fg = "#af8787", ctermfg = 138 },
    MdHlConclusion           = { fg = "#ffd787", ctermfg = 222, bg = "#875fd7", ctermbg = 98 },
    MdHlH1                   = { fg = "#ff5f5f", ctermfg = 203, bg = "#5f0000", ctermbg = 52, underline = true },
    MdHlTag                  = { fg = "#ff5f5f", ctermfg = 203, bg = "#5f0000", ctermbg = 52 },
    MdHlH2                   = { fg = "#ff5f5f", ctermfg = 203, underline = true },
    MdHlList                 = { fg = "#ffd7ff", ctermfg = 225, bold = true },
    MdHlArrow                = { fg = "#d7afd7", ctermfg = 182 },
    MdHlStatementStrong      = { fg = "#ffd787", ctermfg = 222, bg = "#875fd7", ctermbg = 98, bold = true },
    MdHlBlock                = { fg = "#ffd787", ctermfg = 222 },
    MdHlProperty             = { fg = "#afafff", ctermfg = 147 },

    MdHlCommentText          = { fg = "#767676", ctermfg = 243 },
    MdHlQuoteBlockHide       = { fg = "#6c6c6c", ctermfg = 242, bg = "#6c6c6c", ctermbg = 242 },
    MdHlQuoteBlockText       = { fg = "#a8a8a8", ctermfg = 248, italic = true },

    MdHlColorBlockBlue       = { fg = "#5f87d7", ctermfg = 68, bg = "#5f87d7", ctermbg = 68 },
    MdHlColorBlockBlueText   = { fg = "#afafff", ctermfg = 147, bg = "#262626", ctermbg = 235, italic = true },
    MdHlColorBlockRed        = { fg = "#ff8787", ctermfg = 210, bg = "#ff8787", ctermbg = 210 },
    MdHlColorBlockRedText    = { fg = "#ffafaf", ctermfg = 217, bg = "#262626", ctermbg = 235, italic = true },
    MdHlColorBlockGreen      = { fg = "#afd787", ctermfg = 150, bg = "#afd787", ctermbg = 150 },
    MdHlColorBlockGreenText  = { fg = "#afd7af", ctermfg = 151, bg = "#262626", ctermbg = 235, italic = true },
    MdHlColorBlockTurkis     = { fg = "#87d7d7", ctermfg = 116, bg = "#87d7d7", ctermbg = 116 },
    MdHlColorBlockTurkisText = { fg = "#afd7d7", ctermfg = 152, bg = "#262626", ctermbg = 235, italic = true },
    MdHlColorBlockYellow     = { fg = "#d7d787", ctermfg = 186, bg = "#d7d787", ctermbg = 186 },
    MdHlColorBlockYellowText = { fg = "#d7d7af", ctermfg = 187, bg = "#262626", ctermbg = 235, italic = true },
}

for group, opts in pairs(hl_defs) do
    vim.api.nvim_set_hl(0, group, opts)
end

local HL_MAP = {
    [tonumber(lib.HL_ARROW)]                   = "MdHlArrow",
    [tonumber(lib.HL_ARROW_BIG)]               = "MdHlArrowBig",
    [tonumber(lib.HL_BLOCK)]                   = "MdHlBlock",
    [tonumber(lib.HL_CODE_BLOCK)]              = "MdHlCodeBlock",
    [tonumber(lib.HL_CODE_BLOCK_HIDE)]         = "MdHlCodeBlockHide",
    [tonumber(lib.HL_COMMENT_BLOCK)]           = "MdHlCommentBlock",
    [tonumber(lib.HL_CONCLUSION)]              = "MdHlConclusion",
    [tonumber(lib.HL_CURSIVE)]                 = "MdHlCursive",
    [tonumber(lib.HL_H1)]                      = "MdHlH1",
    [tonumber(lib.HL_H2)]                      = "MdHlH2",
    [tonumber(lib.HL_H3)]                      = "MdHlH3",
    [tonumber(lib.HL_H4)]                      = "MdHlH4",
    [tonumber(lib.HL_H5)]                      = "MdHlH5",
    [tonumber(lib.HL_HIDE_DEFAULT)]            = "MdHlHideDefault",
    [tonumber(lib.HL_HIDE_STRONG)]             = "MdHlHideStrong",
    [tonumber(lib.HL_LINK)]                    = "MdHlLink",
    [tonumber(lib.HL_LIST)]                    = "MdHlList",
    [tonumber(lib.HL_MARKER)]                  = "MdHlMarker",
    [tonumber(lib.HL_MARKER_HIDE)]             = "MdHlMarkerHide",
    [tonumber(lib.HL_PROPERTY)]                = "MdHlProperty",
    [tonumber(lib.HL_STATEMENT)]               = "MdHlStatement",
    [tonumber(lib.HL_STATEMENT_STRONG)]        = "MdHlStatementStrong",
    [tonumber(lib.HL_STRIKE)]                  = "MdHlStrike",
    [tonumber(lib.HL_STRING)]                  = "MdHlString",
    [tonumber(lib.HL_STRONG)]                  = "MdHlStrong",
    [tonumber(lib.HL_TAG)]                     = "MdHlTag",
    [tonumber(lib.HL_TODO_CLOSED)]             = "MdHlTodoClosed",
    [tonumber(lib.HL_TODO_OPEN)]               = "MdHlTodoOpen",

    [tonumber(lib.HL_COMMENT_TEXT)]            = "MdHlCommentText",
    [tonumber(lib.HL_QUOTE_BLOCK_HIDE)]        = "MdHlQuoteBlockHide",
    [tonumber(lib.HL_QUOTE_BLOCK_TEXT)]        = "MdHlQuoteBlockText",

    [tonumber(lib.HL_COLOR_BLOCK_BLUE)]        = "MdHlColorBlockBlue",
    [tonumber(lib.HL_COLOR_BLOCK_BLUE_TEXT)]   = "MdHlColorBlockBlueText",
    [tonumber(lib.HL_COLOR_BLOCK_RED)]         = "MdHlColorBlockRed",
    [tonumber(lib.HL_COLOR_BLOCK_RED_TEXT)]    = "MdHlColorBlockRedText",
    [tonumber(lib.HL_COLOR_BLOCK_GREEN)]       = "MdHlColorBlockGreen",
    [tonumber(lib.HL_COLOR_BLOCK_GREEN_TEXT)]  = "MdHlColorBlockGreenText",
    [tonumber(lib.HL_COLOR_BLOCK_TURKIS)]      = "MdHlColorBlockTurkis",
    [tonumber(lib.HL_COLOR_BLOCK_TURKIS_TEXT)] = "MdHlColorBlockTurkisText",
    [tonumber(lib.HL_COLOR_BLOCK_YELLOW)]      = "MdHlColorBlockYellow",
    [tonumber(lib.HL_COLOR_BLOCK_YELLOW_TEXT)] = "MdHlColorBlockYellowText",
}

local mdhlns = vim.api.nvim_create_namespace("mdhl")

local DEFAULT_COLORCOLUMN = 80

local function get_first_colorcolumn()
    local cc = vim.opt.colorcolumn:get()[1]
    if not cc then
        return DEFAULT_COLORCOLUMN
    end

    local num = tonumber(cc)
    if num and num > 0 then
        return num
    end

    if cc:sub(1, 1) == "+" or cc:sub(1, 1) == "-" then
        local tw = vim.bo.textwidth
        return tw > 0 and (tw + (tonumber(cc) or 0)) or nil
    end

    return DEFAULT_COLORCOLUMN
end

local COL_WIDTH = get_first_colorcolumn() - 4

local function highlight_buffer(bufnr)
    local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
    local text = table.concat(lines, "\n")

    local opts = ffi.new("ParserOpt", {})
    local list = lib.parse_md_highlights(text, #text, opts)

    if list.mem.tokens_actual ~= list.mem.tokens_req then
        print(string.format("[Mdhl] OOM: %i tokens need %i (avail was %i)", list.token_count, list.mem.tokens_req,
            list.mem.avail));
    end

    local lastLocationIdx = tonumber(list.count) - 1

    -- remove all old highlights
    vim.api.nvim_buf_clear_namespace(bufnr, mdhlns, 0, -1)

    for i = 0, lastLocationIdx do
        local loc = list.locations[i]
        local styleNumber = tonumber(loc.style_id)
        local hl_group = HL_MAP[styleNumber]

        local isEol = bit.band(tonumber(loc.style_flags) or 0, tonumber(ffi.C.STYLE_FULL_WIDTH) or 0) ~= 0
        local isColWidth = bit.band(tonumber(loc.style_flags) or 0, tonumber(ffi.C.STYLE_COL_WIDTH) or 0) ~= 0


        local startLine = loc.start_line - 1
        local startCol = loc.start_col - 1
        local endLine = loc.end_line - 1
        local endCol = loc.end_col - 1

        local lineLen = #lines[loc.start_line]

        -- because we need to include the newline for it to work (ext mark quirk)
        if isEol then
            endLine = loc.end_line
            endCol = 0
        end

        if hl_group then
            -- we need to add space padding in order to achieve the desired
            -- effect, to color until col x after the text
            -- PERF: Dunno if this is very inefficient to append all these
            -- strings, would need to check
            if isColWidth then
                endCol = lineLen
                if lineLen < COL_WIDTH then
                    local pad = string.rep(" ", COL_WIDTH - lineLen)
                    vim.api.nvim_buf_set_extmark(bufnr, mdhlns, startLine, lineLen, {
                        virt_text = { { pad, hl_group } },
                        virt_text_pos = "inline",
                    })
                end
            end

            vim.api.nvim_buf_set_extmark(bufnr, mdhlns, startLine, startCol, {
                end_row = endLine,
                end_col = endCol,
                hl_group = hl_group,
                priority = 200,
                hl_eol = isEol
            })
        end
    end
end

return {
    highlight_buffer = highlight_buffer
}
