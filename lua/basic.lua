--基本配置

--相对行号
vim.wo.number = true
vim.wo.relativenumber = true

--高亮光标所在行
vim.wo.cursorline = true

--缩进
vim.o.cindent = true
vim.o.cinoptions = 'go,L0,:0'


--Tab
--vim.opt.expandtab = true       -- 将 Tab 转换为空格
vim.opt.tabstop = 4            -- 一个 Tab 显示为四个空格
vim.opt.shiftwidth = 4         -- 自动缩进时使用四个空格
--vim.opt.softtabstop = 4        -- 插入时使用四个空格

--折行
vim.o.wrap = false
--启用终端颜色
vim.opt.termguicolors = true

--剪贴板配置
--本地 WSL：使用 Windows 自带的 clip.exe / powershell.exe
--SSH 远程：使用 OSC52（需终端支持，Windows Terminal 仅支持 copy）
if os.getenv('SSH_TTY') == nil and vim.fn.executable('clip.exe') == 1 then
    vim.g.clipboard = {
        name = 'WslClipboard',
        copy = {
            ['+'] = { 'bash', '-lc', 'iconv -f utf-8 -t utf-16le | clip.exe' },
            ['*'] = { 'bash', '-lc', 'iconv -f utf-8 -t utf-16le | clip.exe' },
        },
        paste = {
            ['+'] = {
                'bash', '-lc',
                "powershell.exe -NoProfile -Command \"[Console]::OutputEncoding=[Text.Encoding]::UTF8; Get-Clipboard\" | iconv -f utf-8 -t utf-8 | tr -d '\\r'",
            },
            ['*'] = {
                'bash', '-lc',
                "powershell.exe -NoProfile -Command \"[Console]::OutputEncoding=[Text.Encoding]::UTF8; Get-Clipboard\" | iconv -f utf-8 -t utf-8 | tr -d '\\r'",
            },
        },
        cache_enabled = 0,
    }
elseif os.getenv('SSH_TTY') ~= nil then
    --远程 SSH 环境，启用 OSC52 仅用于 copy，paste 回退到 " 寄存器避免卡死
    local termfeatures = vim.g.termfeatures or {}
    termfeatures.osc52 = true
    vim.g.termfeatures = termfeatures

    local function my_paste(_)
        return function()
            local content = vim.fn.getreg('"')
            return vim.split(content, '\n')
        end
    end

    vim.g.clipboard = {
        name = 'OSC 52',
        copy = {
            ['+'] = require('vim.ui.clipboard.osc52').copy('+'),
            ['*'] = require('vim.ui.clipboard.osc52').copy('*'),
        },
        paste = {
            ['+'] = my_paste('+'),
            ['*'] = my_paste('*'),
        },
        cache_enabled = 0,
    }
end

if vim.g.neovide then
    vim.o.guifont = "Maple Mono SC NF:h12"
    vim.opt.linespace = 0
    --vim.g.neovide_cursor_vfx_mode = "wireframe"
	vim.g.neovide_opacity = 0.9
    --vim.g.neovide_transparency = 0.9 
    vim.g.neovide_input_ime = true
    vim.g.neovide_scroll_animation_length = 0.15
	vim.g.neovide_cursor_trail_size = 0.7

	local normal = vim.api.nvim_get_hl(0, { name = "Normal" })
	vim.g.neovide_title_background_color = string.format("#%06x", normal.bg or 0)
	vim.g.neovide_title_text_color = "#94afe0"

    local function set_ime(args)
        if args.event:match("Enter$") then
            vim.g.neovide_input_ime = true
        else
            vim.g.neovide_input_ime = false
        end
    end

    local ime_input = vim.api.nvim_create_augroup("ime_input", { clear = true })
    
    vim.api.nvim_create_autocmd({ "InsertEnter", "InsertLeave" }, {
        group = ime_input,
        pattern = "*",
        callback = set_ime
    })
    
    vim.api.nvim_create_autocmd({ "CmdlineEnter", "CmdlineLeave" }, {
        group = ime_input,
        pattern = "[/\\?]",
        callback = set_ime
    })

end

--配置特定文件的打开类型
-- vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
--   pattern = {"*.in", "*.h.in"},
--   callback = function()
--     vim.bo.filetype = "plaintext"
--   end,
-- })

vim.filetype.add({
	extension = {
		ixx = "cpp",
		--h = "c",
	},
})



