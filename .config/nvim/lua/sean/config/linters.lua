-- Each matching rule runs on save alongside the standard linters.
-- Use unique names. The marker selects the working directory, never the command.
return {
  -- example = {
  --   filetype = 'go',
  --   detect = { '.custom-lint.yml' },
  --   command = 'custom-lint',
  --   args = { '--check' },
  --   append_fname = true, -- Set false for a project-wide command.
  --   stream = 'both', -- stdout, stderr or both
  --   -- Default output: path:line:column: message. Override with parser = function(...) ... end.
  -- },
}
