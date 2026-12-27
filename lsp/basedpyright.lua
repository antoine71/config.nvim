return {
  cmd = { "basedpyright-langserver", "--stdio" },
  filetypes = { "python" },
  settings = { basedpyright = { analysis = { typeCheckingMode = "standard" } } },
  root_markers = {
    "pyproject.toml",
    "pyrightconfig.json",
    "setup.py",
    "requirements.txt",
    ".git",
  },
}
