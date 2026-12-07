return {
  {
    "abhinandh-s/age.nvim",
    cmd = { "Age" },
    config = function()
      require("age").setup({
        key_file = vim.fn.expand("~/.config/sops/age/keys.txt"),
      })
    end,
  },
  {
    "gdemoro/inline-age.nvim",
    config = function()
      require("inline-age").setup({
        -- Required: a native age X25519 recipient (age1...), lowercase bech32.
        recipient = "age1uvfaxz3l2kh0sa45h9ftvndzdee9e34meaylw5ksukjn3fdhl5zs8qmh7d",
        -- Required: a plaintext native identity (AGE-SECRET-KEY-1...) used for
        -- :AgeEdit and :AgeDecrypt. Either a filesystem path string, or a
        -- zero-argument function returning exactly one path (resolved on demand
        -- at :AgeEdit / :AgeDecrypt).
        identity = function() return vim.fn.expand("~/.config/sops/age/keys.txt") end,
        -- Optional tuning:
        timeout = 30000, -- milliseconds, bounded synchronous wait per age call
        age_binary = "age", -- executable name or path
      })
    end,
  },
}
