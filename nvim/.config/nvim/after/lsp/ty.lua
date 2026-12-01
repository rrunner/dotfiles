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
      -- limit type checking to open files (to reduce CPU usage for PEP723 scripts)
      diagnosticMode = vim.g.ty_diagnostic_mode,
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
