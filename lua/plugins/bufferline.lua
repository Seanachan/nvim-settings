local keys = {
	-- 使用 Shift+H / Shift+L 快速切換左右分頁
	{ "<S-h>", "<cmd>BufferLineCyclePrev<cr>", desc = "Prev Buffer" },
	{ "<S-l>", "<cmd>BufferLineCycleNext<cr>", desc = "Next Buffer" },
	-- 顯示字母標籤，按字母跳到該分頁
	{ "<leader>bp", "<cmd>BufferLinePick<cr>", desc = "Pick Buffer" },
	-- 關閉目前分頁
	{ "<leader>bd", "<cmd>bdelete<cr>", desc = "Delete Buffer" },
	-- 關閉其他分頁（未存檔的會保留）
	{ "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", desc = "Close Other Buffers" },
}
-- <leader>1..9 直接跳到第 N 個分頁
for i = 1, 9 do
	table.insert(keys, { "<leader>" .. i, "<cmd>BufferLineGoToBuffer " .. i .. "<cr>", desc = "Go to Buffer " .. i })
end

return {
	"akinsho/bufferline.nvim",
	version = "*",
	dependencies = "nvim-tree/nvim-web-devicons",
	event = "VeryLazy",
	keys = keys,
	opts = {
		options = {
			numbers = "ordinal", -- 分頁顯示位置編號，對應 <leader>1..9
			close_command = "bdelete %d", -- 預設是 bdelete!，會丟掉未存檔的修改
			diagnostics = "nvim_lsp", -- 在分頁上顯示 LSP 錯誤/警告數量
			offsets = {
				{
					filetype = "neo-tree",
					text = "File Explorer",
					highlight = "Directory",
					separator = true, -- 如果有開左側檔案樹，上方分頁會自動對齊右側編輯區
				},
			},
		},
	},
}
