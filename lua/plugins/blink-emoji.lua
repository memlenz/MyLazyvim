return {
  "saghen/blink.cmp",
  dependencies = {
    "moyiz/blink-emoji.nvim",
  },
  opts = {
    sources = {
      default = {
        -- Ajoute "emoji" à la fin de la liste par défaut (tu peux le déplacer si tu veux)
        "emoji",
      },
      providers = {
        emoji = {
          module = "blink-emoji",
          name = "Emoji",
          score_offset = 15, -- Priorité un peu plus basse que LSP (ajuste si besoin)
          opts = {
            insert = true, -- Insère l'emoji (pas le nom)
            trigger = function()
              return { ":" } -- Déclenche sur ":" (comme :smile:)
            end,
          },
          should_show_items = function()
            -- Optionnel : active seulement pour certains filetypes (ex. markdown, git commits)
            -- return vim.tbl_contains(
            --   { "markdown", "gitcommit", "txt" },
            --   vim.bo.filetype
            -- )
            return true -- Active pour tous les filetypes
          end,
        },
      },
    },
  },
}
