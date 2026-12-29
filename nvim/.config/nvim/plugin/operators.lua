-- text edit operators
require("mini.operators").setup({
  -- evaluate text and replace with output
  evaluate = {
    prefix = "",
  },

  -- exchange text regions
  exchange = {
    prefix = "cx",
  },

  -- multiply (duplicate) text
  multiply = {
    prefix = "",
  },

  -- replace text with register
  replace = {
    prefix = "cr",
  },

  -- sort text
  sort = {
    prefix = "cs",
  },
})

vim.keymap.set("n", "crl", function()
  return "cr$"
end, {
  remap = true,
  silent = true,
  expr = true,
  desc = "Replace from cursor location to end of line",
})
