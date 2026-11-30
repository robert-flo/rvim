-- Tasks & Issues: TAREA-NNN / ISSUE-NNN notes per repository or home-repo,
-- with a shared status and pickers. One subfolder per owner under a central
-- root, one file per note. The first line "Estado: backlog|in-progress|done"
-- is the status, cycled from the buffer. Legacy states (idea, plan, hecha, no)
-- still read, classify as their equivalent, and the cycle migrates them.

local STATUS = { "backlog", "in-progress", "done" }
local DEFAULT = "backlog"
-- Estados legados: las listas los clasifican como su equivalente
local LEGACY = { idea = "backlog", plan = "in-progress", hecha = "done", ["no"] = "done" }
-- El ciclo migra un legado un paso hacia su equivalente
local LEGACY_NEXT = { idea = "backlog", plan = "in-progress", hecha = "done", ["no"] = "backlog" }

local KINDS = {
	task = {
		dir_opt = "rvim_tasks_dir",
		default_root = "~/z/vaults/rf-tareas",
		fmt = "TAREA-%03d.md",
		pat = "^TAREA%-(%d+)%.md$",
		label = "TAREA",
		title = "Tareas",
	},
	issue = {
		dir_opt = "rvim_issues_dir",
		default_root = "~/z/vaults/rf-issues",
		fmt = "ISSUE-%03d.md",
		pat = "^ISSUE%-(%d+)%.md$",
		label = "ISSUE",
		title = "Issues",
	},
}

local M = {}

--- Central root of a kind of note (task/issue), overridable with
--- vim.g.rvim_tasks_dir / vim.g.rvim_issues_dir
function M.root(kind)
	local k = KINDS[kind or "task"]
	return vim.g[k.dir_opt] or vim.fn.expand(k.default_root)
end

--- Root where the home-repos live, overridable with vim.g.rvim_home_repos_dir
function M.home_repos_root()
	return vim.g.rvim_home_repos_dir or "/z-home-repos"
end

--- Home-repos available (subdirectories of the home-repos root), sorted
function M.home_repos()
	local r = M.home_repos_root()
	local out = {}
	if vim.fn.isdirectory(r) == 0 then
		return out
	end
	for name, t in vim.fs.dir(r) do
		if t == "directory" then
			out[#out + 1] = name
		end
	end
	table.sort(out)
	return out
end

--- Root where the plain repos live (Tareas: NEW - Choose Repo), overridable
--- with vim.g.rvim_repos_dir
function M.repos_root()
	return vim.g.rvim_repos_dir or "/z-home-repos/repos"
end

--- Repos available (subdirectories of the repos root), sorted
function M.repos()
	local r = M.repos_root()
	local out = {}
	if vim.fn.isdirectory(r) == 0 then
		return out
	end
	for name, t in vim.fs.dir(r) do
		if t == "directory" then
			out[#out + 1] = name
		end
	end
	table.sort(out)
	return out
end

--- Name of the repository of the current buffer (basename of the git root), "general" if outside a repo.
--- From a note under either root, the owner is its own subfolder
--- (permite crear varias notas seguidas y crear desde el picker)
function M.repo_name(bufnr)
	bufnr = bufnr or 0
	local file = vim.api.nvim_buf_get_name(bufnr)
	if file ~= "" then
		for kind in pairs(KINDS) do
			local r = M.root(kind)
			if file:find(r, 1, true) == 1 then
				return vim.fs.basename(vim.fs.dirname(file))
			end
		end
	end
	local dir = file ~= "" and vim.fs.dirname(file) or vim.uv.cwd() or "."
	local top = vim.fs.root(dir, ".git")
	return top and vim.fs.basename(top) or "general"
end

--- Home-repo of the current buffer, if the buffer lives in one (under the
--- home-repos root or inside an existing ISSUE); nil otherwise
local function current_home()
	local file = vim.api.nvim_buf_get_name(0)
	if file == "" then
		return nil
	end
	local ir = M.root("issue")
	if file:find(ir, 1, true) == 1 then
		return vim.fs.basename(vim.fs.dirname(file))
	end
	local hr = M.home_repos_root()
	if file:find(hr, 1, true) == 1 then
		return file:sub(#hr + 2):match("^([^/]+)")
	end
	return nil
end

local function next_number(dir, pat)
	local max = 0
	for name, _ in vim.fs.dir(dir) do
		local n = tonumber(name:match(pat))
		if n and n > max then
			max = n
		end
	end
	return max + 1
end

--- Choose one name with vim.ui.select and run cb(name)
local function pick_one(prompt, names, empty_msg, cb)
	if #names == 0 then
		return vim.notify(empty_msg, vim.log.levels.WARN, { title = "Tareas & Issues" })
	end
	vim.ui.select(names, { prompt = prompt }, function(choice)
		if choice then
			cb(choice)
		end
	end)
end

local function choose_for(kind, cb)
	if kind == "task" then
		return pick_one("Repo de la tarea", M.repos(),
			("No hay repos en %s"):format(M.repos_root()), cb)
	end
	return pick_one("Home-repo del issue", M.home_repos(),
		("No hay home-repos en %s"):format(M.home_repos_root()), cb)
end

--- Create a new note. Tasks go to the buffer's repository, or to a repo picked
--- from the repos root with opts.choose; issues go to the buffer's home-repo,
--- or to a home-repo picked with opts.choose (an issue outside any home-repo
--- asks). Explicit opts.repo / opts.home skip any selection.
function M.new(kind, opts)
	kind = kind or "task"
	opts = opts or {}
	if opts.repo then
		return M.create(kind, opts.repo)
	end
	if opts.home then
		return M.create(kind, opts.home)
	end
	if opts.choose then
		return choose_for(kind, function(owner)
			M.create(kind, owner)
		end)
	end
	if kind == "issue" then
		local home = current_home()
		if not home then
			vim.notify("No estás dentro de un home-repo; elige uno", vim.log.levels.WARN, { title = "Issues" })
			return choose_for(kind, function(owner)
				M.create(kind, owner)
			end)
		end
		return M.create(kind, home)
	end
	M.create(kind, M.repo_name())
end

--- Write KIND-NNN in the owner's subfolder and open it, cursor ready to type
function M.create(kind, owner)
	local k = KINDS[kind or "task"]
	local dir = M.root(kind) .. "/" .. owner
	vim.fn.mkdir(dir, "p")
	local n = next_number(dir, k.pat)
	local path = ("%s/%s"):format(dir, k.fmt:format(n))
	vim.fn.writefile({
		"Estado: " .. DEFAULT,
		"Repo: " .. owner,
		"",
		("# %s %03d"):format(k.label, n),
		"",
	}, path)
	vim.cmd("edit " .. vim.fn.fnameescape(path))
	vim.api.nvim_win_set_cursor(0, { 5, 0 })
	vim.notify(("%s %03d creada en %s"):format(k.label, n, owner), vim.log.levels.INFO, { title = k.title })
end

--- Status of a note file on disk (first line "Estado: <status>"); nil if it does not have one
function M.status(file)
	local f = io.open(file, "r")
	if not f then
		return nil
	end
	local first = f:read("*l")
	f:close()
	return first and first:match("^Estado:%s*(%S+)") or nil
end

--- Cycle the status of the current buffer's note. Shared states cycle
--- backlog -> in-progress -> done -> backlog; a legacy state migrates one step
--- to its equivalent (idea->backlog, plan->in-progress, hecha->done, no->backlog).
--- Writes when the file is under either root.
function M.cycle()
	local buf = 0
	local file = vim.api.nvim_buf_get_name(buf)
	if file == "" then
		return vim.notify("There is no file open in this buffer", vim.log.levels.WARN, { title = "Tareas & Issues" })
	end
	local first = vim.api.nvim_buf_get_lines(buf, 0, 1, false)[1] or ""
	local cur = first:match("^Estado:%s*(%S+)")
	local nxt = DEFAULT
	if cur then
		nxt = LEGACY_NEXT[cur]
		if not nxt then
			for i, s in ipairs(STATUS) do
				if s == cur then
					nxt = STATUS[i % #STATUS + 1]
				end
			end
		end
		nxt = nxt or DEFAULT
		vim.api.nvim_buf_set_lines(buf, 0, 1, false, { "Estado: " .. nxt })
	else
		vim.api.nvim_buf_set_lines(buf, 0, 0, false, { "Estado: " .. DEFAULT, "" })
	end
	local under = false
	for kind in pairs(KINDS) do
		if file:find(M.root(kind), 1, true) == 1 then
			under = true
		end
	end
	if under then
		vim.cmd("silent! write")
	end
	vim.notify(("Estado: %s"):format(nxt), vim.log.levels.INFO, { title = "Tareas & Issues" })
end

local function head_of(file)
	local f = io.open(file, "r")
	if not f then
		return nil
	end
	local status, title, heading
	for line in f:lines() do
		if not status then
			status = line:match("^Estado:%s*(%S+)")
		end
		if line:match("%S") then
			if line:match("^%s*#") then
				heading = heading or line:gsub("^%s*#+%s*", ""):gsub("%s+$", "")
			elseif line:match("^%s*Estado:") then
				-- la primera linea es el estado, no es titulo
			elseif line:match("^%s*Repo:") then
				-- la segunda linea es el owner, no es titulo
			elseif not title then
				title = line:gsub("^%s+", ""):gsub("%s+$", "")
			end
		end
		if status and title then
			break
		end
	end
	f:close()
	return status or DEFAULT, title or heading or "(no title)"
end

--- Notes of a kind (optionally scoped to one owner folder) as picker items:
--- { file, owner, status, text = "owner · KIND-NNN · status · title" }
function M.items(kind, owner)
	local k = KINDS[kind or "task"]
	local r = M.root(kind)
	local out = {}
	if vim.fn.isdirectory(r) == 0 then
		return out
	end
	for repo, t in vim.fs.dir(r) do
		if t == "directory" and (owner == nil or repo == owner) then
			local dir = r .. "/" .. repo
			for name, _ in vim.fs.dir(dir) do
				local num = name:match(k.pat)
				if num then
					local file = dir .. "/" .. name
					local status, title = head_of(file)
					out[#out + 1] = {
						file = file,
						owner = repo,
						status = status or DEFAULT,
						text = ("%s · %s-%s · %s · %s"):format(repo, k.label, num, status or DEFAULT, title or "(no title)"),
					}
				end
			end
		end
	end
	table.sort(out, function(a, b)
		return a.text < b.text
	end)
	return out
end

--- Filter items by view: "all", or one state ("backlog", "in-progress", "done");
--- legacy states count as their equivalent
function M.filter(items, view)
	if not view or view == "all" then
		return items
	end
	return vim.tbl_filter(function(it)
		return (LEGACY[it.status] or it.status) == view
	end, items)
end

--- Open the picker: list(kind, view, owner); owner scopes to one folder
function M.list(kind, view, owner)
	kind = kind or "task"
	view = view or "all"
	local k = KINDS[kind]
	local items = M.filter(M.items(kind, owner), view)
	require("snacks").picker({
		title = ("%s (%s%s)"):format(k.title, view, owner and " · " .. owner or ""),
		items = items,
		format = function(item, _)
			return { { item.text } }
		end,
	})
end

--- Remote of the notes vault (one private repo for both roots); override
--- with vim.g.rvim_notes_remote
local function remote_url()
	return vim.g.rvim_notes_remote or "https://github.com/robert-flo/rf-notes.git"
end

-- Auto-commit y push: tras guardar una nota bajo cualquiera de las dos raices,
-- se hace add+commit+push del UNICO repo de boveda (el padre comun de las
-- raices, p.ej. ~/z/vaults) en segundo plano y en silencio: nada bloquea el
-- editor y un fallo de red o de credenciales deja el commit local. En el
-- primer guardado se inicializa la boveda (rama main) con un .gitignore de
-- lista blanca que solo trackea rf-tareas/ y rf-issues/, y se agrega el
-- remoto privado. Si la boveda vive dentro de un repo ajeno (un ancestro con
-- .git), no se toca nada.
local function autocommit(file)
	local root
	for kind in pairs(KINDS) do
		local r = vim.fn.expand(M.root(kind))
		if file:find(r, 1, true) == 1 then
			root = r
		end
	end
	if not root then
		return
	end
	local vault = vim.fs.dirname(root)
	local name = vim.fn.fnamemodify(file, ":t")
	local script = table.concat({
		"cd " .. vim.fn.shellescape(vault) .. " || exit 0",
		'top="$(git rev-parse --show-toplevel 2>/dev/null)"',
		'if [ -z "$top" ]; then git init -q -b main 2>/dev/null || git init -q; elif [ "$top" != "$(pwd -P)" ]; then exit 0; fi',
		'if [ ! -f .gitignore ]; then { echo "/*"; echo "!/.gitignore"; echo "!/rf-tareas/"; echo "!/rf-issues/"; } > .gitignore; fi',
		'git remote get-url origin >/dev/null 2>&1 || git remote add origin "' .. remote_url() .. '"',
		"git add -A",
		"git commit -m 'auto: " .. name .. "' >/dev/null 2>&1 || true",
		"git push -q origin HEAD >/dev/null 2>&1 || true",
	}, "\n")
	vim.system({ "bash", "-c", script }, {}, function() end)
end

--- Register the BufWritePost auto-commit for note saves (hooked from config/autocmds.lua)
function M.setup_autocommit()
	vim.api.nvim_create_autocmd("BufWritePost", {
		group = vim.api.nvim_create_augroup("rvim_tareas_autocommit", { clear = true }),
		callback = function(args)
			autocommit(vim.fn.fnamemodify(args.file, ":p"))
		end,
	})
end

return M

