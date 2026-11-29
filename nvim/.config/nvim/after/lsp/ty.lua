-- limit type checking to the current file for PEP723 scripts
local ty_settings = (function()
  if vim.g.python_uv_ty_script == "script" then
    return { diagnosticMode = "openFilesOnly" }
  end
  return { diagnosticMode = "workspace" }
end)()

return {
  cmd = { "ty", "server" },
  root_markers = vim.g.py_root_markers,
  filetypes = { "python" },
  -- init_options = {
  -- logFile = "~/ty.log",
  -- logLevel = "debug",
  -- },
  settings = {
    ty = {
      disableLanguageServices = false,
      diagnosticMode = ty_settings.diagnosticMode,
      showSyntaxErrors = false,
      inlayHints = {
        variableTypes = true,
        callArgumentNames = true,
      },
      completions = {
        autoImport = true,
        completeFunctionParentheses = true,
      },
      -- inline settings always take precedence over the settings in configuration files (incl. configurationFile)
      -- configurationFile = "./.config/ty.toml",
      configuration = {
        -- rules = {
        --   ["unresolved-reference"] = "warn",
        -- },
        ["project-manager"] = {
          project = "uv",
          script = "uv",
        },
      },
    },
  },
}
