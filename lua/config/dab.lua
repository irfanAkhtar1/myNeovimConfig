return {
  {
    "mfussenegger/nvim-dap",

    config = function()
      local dap = require("dap")

      -- ─── GDB Adapter ─────────────────────────────────────
      dap.adapters.gdb = {
        type = "executable",
        command = "gdb",
        args = { "-q", "--interpreter=dap" },
      }

      -- ─── NASM / x86-64 ───────────────────────────────────
      dap.configurations.asm = {
        {
          name = "Debug NASM",
          type = "gdb",
          request = "launch",

          program = function()
            local dir = vim.fn.expand("%:p:h")
            local name = vim.fn.expand("%:t:r")
            return dir .. "/" .. name
          end,

          cwd = function()
            return vim.fn.expand("%:p:h")
          end,

          stopAtEntry = true,
        },
      }

      -- Some filetype setups use "nasm"
      dap.configurations.nasm = dap.configurations.asm

      -- ─── Breakpoint Signs ────────────────────────────────
      vim.fn.sign_define("DapBreakpoint", {
        text = "●",
        texthl = "DiagnosticError",
      })

      vim.fn.sign_define("DapStopped", {
        text = "▶",
        texthl = "DiagnosticWarn",
      })

      -- ─── Debugging Keys ──────────────────────────────────

      vim.keymap.set("n", "<F5>", dap.continue, {
        desc = "Debug: Start / Continue",
      })

      vim.keymap.set("n", "<F9>", dap.toggle_breakpoint, {
        desc = "Debug: Toggle Breakpoint",
      })

      vim.keymap.set("n", "<F10>", dap.step_over, {
        desc = "Debug: Step Over",
      })

      vim.keymap.set("n", "<F11>", dap.step_into, {
        desc = "Debug: Step Into",
      })

      vim.keymap.set("n", "<S-F11>", dap.step_out, {
        desc = "Debug: Step Out",
      })

      vim.keymap.set("n", "<F6>", dap.terminate, {
        desc = "Debug: Stop",
      })
    end,
  },
}

