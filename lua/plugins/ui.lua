return {
  {
    "nvimdev/dashboard-nvim",
    event = "VimEnter",
    opts = function(_, opts)
      -- Logo personnalisé avec emojis
      local logo = [[
                                                 __                               
                                           /  |                              
     _____  ____    ______   _____  ____  $$ |  ______   _______   ________ 
     /     \/    \  /      \ /     \/    \ $$ | /      \ /       \ /        |
     $$$$$$ $$$$  |/$$$$$$  |$$$$$$ $$$$  |$$ |/$$$$$$  |$$$$$$$  |$$$$$$$$/ 
     $$ | $$ | $$ |$$    $$ |$$ | $$ | $$ |$$ |$$    $$ |$$ |  $$ |  /  $$/  
     $$ | $$ | $$ |$$$$$$$$/ $$ | $$ | $$ |$$ |$$$$$$$$/ $$ |  $$ | /$$$$/__ 
     $$ | $$ | $$ |$$       |$$ | $$ | $$ |$$ |$$       |$$ |  $$ |/$$      |
     $$/  $$/  $$/  $$$$$$$/ $$/  $$/  $$/ $$/  $$$$$$$/ $$/   $$/ $$$$$$$$/ 
     🚀 Bienvenue dans Neovim! 😺
     🌟 LazyVim avec emojis ❤️
      ]]
      logo = string.rep("\n", 8) .. logo .. "\n\n"
      opts.config = opts.config or {}
      opts.config.header = vim.split(logo, "\n")
    end,
  },
}
