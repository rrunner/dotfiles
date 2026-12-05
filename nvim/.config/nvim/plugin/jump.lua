require("mini.jump").setup({
  mappings = {
    forward = "f",
    backward = "F",
    forward_till = "t",
    backward_till = "T",
    repeat_jump = ";",
  },
  delay = {
    highlight = 10 ^ 7, -- no highlighting
    idle_stop = 0, -- disable repeating jumps with f,F,t,T
  },
  silent = true,
})

vim.keymap.set({ "n", "x", "o" }, ",", function()
  if MiniJump.state.target == nil then
    return
  end
  local original_backward = MiniJump.state.backward
  MiniJump.jump(nil, not original_backward)
  MiniJump.state.backward = original_backward
end, { desc = "Jump in reverse direction with ," })
