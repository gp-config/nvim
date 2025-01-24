--stylua: ignore start
-- This plugin will highlight the following comments:
--
--
-- COMMON KEYWORDS
----------------------------------------------------------------------------------
-- most of these were spotted in other codebases
--
-- TODO:
-- LATER:
-- FIX:
-- BUG:
-- FIXME:
-- BUGFIX:
-- ISSUE:
-- DANGER:
-- ERROR:
-- WARN:
-- WARNING:
-- XXX:
-- HACK:
-- PERF:
-- OPTIM:
-- OPTIMIZE:
-- PERFORMANCE:
-- TESTING:



--
-- CUSTOM
----------------------------------------------------------------------------------
-- some other ones I like
--
-- GP:         for personal comments & attribution
--@GP:         for personal comments & attribution
-- END:        the ending of a labelled section
-- THEME:      for nice formatting of theme descriptions in `user.colorscheme`
-- CLOSE:      ending of a labelled section
-- HISTORY:    file history markers 
-- SECTION:    for denoting sections of code

--                                4-LETTER CODE SET
---------------------------------------------------
-- for writing snazzy column-aligned comment blocks

-- GPOW:  for personal comments & attribution
-- TODO:  for 'TODO' comments in code file
-- NOTE:  for 'note' comments in code files ; inline comments that explain a small section of code within a function 
-- INFO:  for 'info' comments in code files ; inline comments that explain a small section of code within a function 
-- COMM:  for programmer comments. It's helpful to begin these with your preferred @ and the current date.
-- STRY:  for user story / ticket numbers
-- TCKT:  for user story / ticket numbers
-- LINK:  for snazzy URL references
-- UTIL:  for snazzy util labelling
-- TEST:  for snazzy test labelling
-- ASRT:  for snazzy assertion notes
-- PERF:  for snazzy performance notes
-- MARK:  swift-style mark comments (xcode feature)
-- PASS:  for tests, error boundaries, guards, etc
-- FAIL:  for tests, error boundaries, guards, etc
-- OPEN:  the beginning of a labelled section. close with `CLOSE:` or `END:`


local M = {
  "folke/todo-comments.nvim",
  lazy = false,
  commit = "4a6737a8d70fe1ac55c64dfa47fcb189ca431872",
  dependencies = { "nvim-lua/plenary.nvim" },
  cmd = { "TodoTelescope" },
  opts = {
    keywords = {
      FIX = {
        icon = " ",      -- icon used for the sign, and in search results
        color = "error",  -- can be a hex color, or a named color (see below)
        -- signs = false, -- configure signs for some keywords individually
        alt = {           -- a set of other keywords that all map to this FIX keywords
          "FIXME", "BUG", "BUGFIX", "ISSUE", "DANGER"
        },
      },

      TODO = { icon = " ", color = "error", alt = { "LATER" } },
      HACK = { icon = " ", color = "warning" },
      WARN = { icon = " ", color = "warning", alt = { "WARNING", "XXX" } },
      PERF = { icon = "󱦺 ", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
      NOTE = { icon = "󰍨 ", color = "hint" },
      TEST = { icon = "⏲ ", color = "test", alt = { "TESTING", "PASSED", "FAILED" } },
      PASS = { icon = " ", color = "success", alt = { "PASSED", "FAILED" }},
      FAIL = { icon = "x ", color = "error" },
      ERROR = { icon = " ", color = "error" },
      THEME = { icon = " ", color = "info" },
      DESC = { icon = "󰍨 ", color = "info", alt = { "INFO" } },
      COMM = { icon = "󰍨 ", color = "warning", alt = { "INFO" } },
      ASSERT = { icon = "⏲ ", color = "success", alt = { "ASRT", "ASSERTION", "CHECK", "GUARD" } },
      LINK = { icon = " ", color = "link", alt = { "STRY", "TCKT" } },
      GP = { icon = " ", color = "link", alt = { "GPOW" } },
      UTIL = { icon = " ", color = "warning", },
      MARK = { icon = " ", color = "warning", alt = { "SECTION", "OPEN", "END", "CLOSE" } },
      HISTORY = { icon = "󱦺 " },
    },
    colors = {
      success = { "DiagnosticHint", "#10B981" },
      error = { "DiagnosticError", "ErrorMsg", "#DC2626" },
      warning = { "DiagnosticWarn", "WarningMsg", "#FBBF24" },
      info = { "DiagnosticInfo", "#2563EB" },
      hint = { "DiagnosticHint", "#10B981" },
      default = { "Identifier", "#7C3AED" },
      test = { "Identifier", "#FF00FF" },
      link = { "#2563EB" },
    },
  },
}

return M
