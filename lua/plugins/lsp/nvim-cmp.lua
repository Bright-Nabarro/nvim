--管理各种补全候选项来源
--加载 luasnip 和 nvim-cmp 插件
local luasnip = require('luasnip')
local cmp = require('cmp')
local pluginKeys = require('keymap')
local lspkind = require('lspkind')

local before = function(entry, vim_item)
	vim_item.menu = ({		-- 补全项的来源信息
                nvim_lsp = '[L]',
                luasnip = '[sn]',
                buffer = '[F]',
                path = '[P]',
                cmp_ai = '[AI]',
            })[entry.source.name]
            return vim_item
	end

-- AI 补全源（FIM，走雷火网关）
local function leihuo_token()
    local f = io.open(vim.fn.expand('~/.config/fish/conf.d/leihuo.fish'), 'r')
    if f then
        for line in f:lines() do
            local t = line:match('ANTHROPIC_AUTH_TOKEN%s+"(.*)"')
            if t then
                f:close()
                return t
            end
        end
        f:close()
    end
    return os.getenv('ANTHROPIC_AUTH_TOKEN')
end

require('cmp_ai.config'):setup({
	max_lines = 1000,
	max_timeout_seconds = 8,
	provider = 'OpenAI',
	provider_options = {
		url = 'https://ai.leihuo.netease.com/v1/chat/completions',
		api_key = leihuo_token(),
		model = 'deepseek-v4-flash-fim',
		temperature = 0.1,
		max_tokens = 256,
		thinking = { type = 'disabled' },
	},
	notify = false,
	run_on_every_keystroke = true,
})

cmp.setup({
	preselect = cmp.PreselectMode.None,
    snippet = {
        -- 必须指定代码片段引擎
        expand = function(args)
            luasnip.lsp_expand(args.body) -- 使用 `luasnip`
        end,
    },
    mapping = pluginKeys.cmp(cmp),
    -- 配置补全菜单外观
    formatting = {
        format = lspkind.cmp_format({
	        mode = 'symbol',		--只显示图标
	        maxwidth = 50,			--最大宽度
	        ellipsis_char = '...',	--省略字符
	        before = before,		--自定义菜单项符号映射
	    }),
    },

    -- 设置补全来源的优先级
    sources = cmp.config.sources({
        { name = 'cmp_ai', priority = 1000 },
        { name = 'nvim_lsp' --[[, max_item_count=12 ]]},
        { name = 'luasnip' },
        { name = 'buffer' },
        { name = 'path' },
    }),
	window = {
		completion = cmp.config.window.bordered(), -- 补全边框
    	documentation = cmp.config.window.bordered(), -- 文档窗口边框
	},
})
