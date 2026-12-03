local M = {}

--- Raíz real de la configuración de rvim.
--- El wrapper exporta NVIM_APPNAME=rvim y XDG_CONFIG_DIRS=/z/nvims, así que
--- stdpath('config') devuelve $XDG_CONFIG_HOME/rvim (~/.config/rvim), que
--- puede no existir o estar vacío. MYVIMRC sí apunta al init.lua encontrado.
function M.root()
	local rc = vim.env.MYVIMRC
	if rc and rc ~= "" then
		return vim.fn.fnamemodify(rc, ":p:h")
	end
	return vim.fn.stdpath("config")
end

--- Ruta a un helper del repo (bin/rvim-dashboard-*), sin depender del $HOME.
function M.bin(name)
	return M.root() .. "/bin/" .. name
end

return M
