local group = vim.api.nvim_create_augroup("user-config", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
  group = group,
  desc = "Highlight copied text",
  callback = function()
    vim.hl.on_yank()
  end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
  group = group,
  desc = "Return to the last edit position",
  callback = function(args)
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    local line_count = vim.api.nvim_buf_line_count(args.buf)
    if mark[1] > 0 and mark[1] <= line_count then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = { "java", "kotlin" },
  desc = "Use 4-space indentation for JVM languages",
  callback = function()
    vim.opt_local.shiftwidth = 4
    vim.opt_local.tabstop = 4
    vim.opt_local.softtabstop = 4
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = "cpp",
  desc = "Single-file C++ exercises",
  callback = function(args)
    local function build(run)
      local file = vim.api.nvim_buf_get_name(args.buf)
      if not file:match("%.cpp$") and not file:match("%.cc$") and not file:match("%.cxx$") then
        vim.notify("Open a .cpp, .cc or .cxx source file first", vim.log.levels.WARN)
        return
      end

      vim.cmd.write()
      local binary = vim.fn.tempname()
      local cmd = { "clang++", "-std=c++17", "-Wall", "-Wextra", "-Wpedantic", file }
      vim.list_extend(cmd, run and { "-o", binary } or { "-fsyntax-only" })
      vim.system(cmd, { text = true }, vim.schedule_wrap(function(result)
        if not vim.api.nvim_buf_is_valid(args.buf) or vim.api.nvim_get_current_buf() ~= args.buf then return end
        if result.stderr ~= "" then
          vim.fn.setqflist({}, " ", {
            title = "C++ diagnostics",
            lines = vim.split(result.stderr, "\n"),
            efm = "%f:%l:%c: %t%*[^:]: %m,%-G%.%#",
          })
          if #vim.fn.getqflist() > 0 then
            vim.cmd.copen()
            if result.code == 0 then vim.cmd.wincmd("p") end
          else
            vim.notify(result.stderr, vim.log.levels.WARN)
          end
        end
        if result.code ~= 0 then return end
        if not run then
          if result.stderr == "" then vim.notify("C++ check passed") end
          return
        end

        vim.cmd("botright 12new")
        vim.bo.bufhidden = "wipe"
        vim.fn.jobstart({ binary }, { term = true, cwd = vim.fs.dirname(file) })
        vim.cmd.startinsert()
      end))
    end

    vim.keymap.set("n", "<leader>rr", function() build(true) end, { buffer = args.buf, desc = "Run C++ file" })
    vim.keymap.set("n", "<leader>rc", function() build(false) end, { buffer = args.buf, desc = "Check C++ file" })
  end,
})
