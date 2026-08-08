require("codecompanion").setup({
    opts = {
        language = "Chinese",
        log_level = "info",
    },
    adapters = {
        http = {
            opts = {
                show_presets = true,
                show_model_choices = true,
            },
            leihuo_ai = function()
                return require("codecompanion.adapters").extend("openai_compatible", {
                    name = "leihuo_ai",
                    formatted_name = "LeiHuo AI (OpenAI)",
                    env = {
                        url = "https://ai.leihuo.netease.com",
                        api_key = "cmd:sed -n 's/.*ANTHROPIC_AUTH_TOKEN \"\\(.*\\)\".*/\\1/p' ~/.config/fish/conf.d/leihuo.fish",
                        chat_url = "/v1/chat/completions",
                    },
                    schema = {
                        model = {
                            default = "deepseek-v4-pro",
                            choices = {
                                ["deepseek-v4-pro"] = { formatted_name = "DeepSeek v4 Pro (免费强推理)" },
                                ["deepseek-v4-flash"] = { formatted_name = "DeepSeek v4 Flash (免费快)" },
                                ["glm-5"] = { formatted_name = "GLM-5" },
                                ["kimi-k2.6"] = { formatted_name = "Kimi K2.6" },
                                ["MiniMax-M3"] = { formatted_name = "MiniMax M3" },
                            },
                        },
                    },
                })
            end,
            leihuo_anthropic = function()
                return require("codecompanion.adapters").extend("anthropic", {
                    name = "leihuo_anthropic",
                    formatted_name = "LeiHuo AI (Anthropic)",
                    url = "https://ai.leihuo.netease.com/v1/messages",
                    env = {
                        api_key = "cmd:sed -n 's/.*ANTHROPIC_AUTH_TOKEN \"\\(.*\\)\".*/\\1/p' ~/.config/fish/conf.d/leihuo.fish",
                    },
                    schema = {
                        model = {
                            default = "claude-sonnet-4-6",
                            choices = {
                                ["claude-sonnet-4-6"] = { formatted_name = "Claude Sonnet 4.6 (主力)" },
                                ["claude-haiku-4-5-20251001"] = { formatted_name = "Claude Haiku 4.5 (轻量快)" },
                                ["claude-sonnet-5"] = { formatted_name = "Claude Sonnet 5" },
                                ["claude-opus-4-6"] = { formatted_name = "Claude Opus 4.6" },
                                ["claude-opus-4-8"] = { formatted_name = "Claude Opus 4.8 (旗舰)" },
                            },
                        },
                    },
                })
            end,
        },
    },
    interactions = {
        chat = {
            adapter = "opencode",
        },
        inline = {
            adapter = "opencode",
        },
        cmd = {
            adapter = "opencode",
        },
        background = {
            adapter = "opencode",
        },
        cli = {
            agent = "opencode",
            agents = {
                opencode = {
                    cmd = "opencode",
                    args = {},
                    description = "OpenCode CLI",
                    provider = "terminal",
                },
                claude_code = {
                    cmd = "claude",
                    args = {},
                    description = "Claude Code CLI",
                    provider = "terminal",
                },
            },
            opts = {
                auto_insert = true,
                reload = true,
            },
        },
    },
})

vim.keymap.set({ 'n', 'v' }, '<leader>cc', function()
    require("codecompanion").toggle()
end, { desc = "codecompanion toggle" })

vim.keymap.set({ 'n', 'v' }, '<leader>cn', ":CodeCompanionChat<cr>", { desc = "codecompanion new chat" })

vim.keymap.set({ 'n', 'v' }, "<leader>cl", ":CodeCompanionActions<cr>", { desc = "codecompanion list actions" })
vim.keymap.set({ 'n', 'v' }, '<leader>cS', ":CodeCompanion ", { desc = "codecompanion chat buffer send prompt" })
vim.keymap.set('v', '<leader>cA', ":CodeCompanionChat Add<cr>", { desc = "codecompanion chat buffer add" })

vim.keymap.set({ 'n', 'v' }, '<leader>ci', ":CodeCompanionCLI<cr>", { desc = "codecompanion new cli" })
vim.keymap.set({ 'n', 'v' }, '<leader>cs', ":CodeCompanionCLI! ", { desc = "codecompanion cli send prompt" })
vim.keymap.set({ 'n', 'v' }, "<leader>ca", function()
    return require("codecompanion").cli("#{this}", { focus = true })
end, { desc = "codecompanion cli add context" })
vim.keymap.set({ 'n', 'v' }, '<leader>cp', function()
    require("codecompanion").cli({ prompt = true })
end, { desc = "codecompanion cli complex prompt" })

vim.keymap.set('v', '<leader>ce', ":CodeCompanionInline<cr>", { desc = "codecompanion inline edit" })

vim.keymap.set({ 'n', 'v' }, '<leader>cq', function()
    require("codecompanion").chat({ prompt = true })
end, { desc = "codecompanion prompt 弹窗" })
