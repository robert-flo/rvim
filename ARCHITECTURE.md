# 🏛️ rvim Architecture: The Complete Technical Guide

Reference manual detailing the architecture, execution lifecycle, dependency graph, internal mechanisms, and design decisions of `rvim`.

---

## 🎯 1. Architectural Philosophy

1. **Native Neovim 0.12+ (Zero Third-Party Manager Overhead)**:
   - Eliminates external managers like `lazy.nvim` or `packer`.
   - Relies on Neovim's native package manager (`vim.pack.add`) paired with `nvim-pack-lock.json` for deterministic revision locking.
   - Uses `vim.loader.enable()` for persistent bytecode compilation, achieving cold boot times under 5 ms.
2. **Decoupled 4-Tier Layer Architecture**:
   - The editor is structured into four distinct, independent layers.
   - The core configuration (Layer 1) has **zero plugin dependencies**—if plugins fail or are disabled, Neovim remains completely functional, responsive, and comfortable.
3. **Strict Namespace Encapsulation (`lua/rvim/`)**:
   - Every internal file lives under the `rvim/` subdirectory within Neovim's `runtimepath`. This eliminates naming collisions with external plugins.
4. **Upstream Parity & Minimal Diff**:
   - Code files mirror the upstream Craftzdog configuration 1:1, modifying only the `craftzdog` $\to$ `rvim` namespace string.
   - All code comments and documentation are maintained in English to facilitate clean git rebases, cherry-picks, and upstream syncs.

---

## 🗺️ 2. Complete Project Topology

```text
rvim/
├── init.lua                          # 🚪 Lifecycle bootstrapper & global API injector
├── ARCHITECTURE.md                   # 📖 Complete technical architecture guide
├── README.md                         # ⌨️ Installation guide & complete keymaps manual
├── install.sh                        # 📦 Automated installer (symlinks config & pack directories)
├── bin/
│   ├── rvim                          # 🚀 Shell wrapper enforcing NVIM_APPNAME="rvim"
│   ├── rvim-dashboard-colors         # 🎨 Dependency-free ANSI color swatch (fallback for colorscript -e square)
│   ├── rvim-dashboard-notify         # 🔔 High-contrast GitHub notification sanitizer for dashboard
│   ├── rvim-dashboard-issues         # 🐛 Universal GitHub issues widget (repo / global assigned fallback)
│   ├── rvim-dashboard-prs            # 🔀 Universal GitHub pull requests widget (repo / global authored fallback)
│   └── rvim-dashboard-status         # 📊 Universal Git working tree diff & system overview widget
├── nvim-pack-lock.json               # 🔒 Pinned git commit hashes for all vim.pack plugins
│
├── after/                            # ⏱️ LAYER 4: LATE RUNTIME OVERRIDES
│   └── lsp/                          # Per-server LSP configuration files
│       ├── clangd.lua                # C / C++ (NDK) background indexing & UTF-16 offsetEncoding
│       ├── cssls.lua                 # CSS / SCSS / Less lint settings
│       ├── lua_ls.lua                # Neovim runtime library & Lua diagnostics
│       ├── oxlint.lua                # Oxlint high-speed Rust linter daemon
│       └── vtsls.lua                 # TypeScript language server optimization & inlay hints
│
└── lua/rvim/                         # 🛡️ PRIVATE NAMESPACE
    ├── config/                       # ⚙️ LAYER 1: NATIVE CORE (Zero external plugins)
    │   ├── options.lua               # Global vim.opt settings, vim._core.ui2 floating cmdline
    │   ├── keymaps.lua               # 29 native keymaps with register isolation ("_, "0)
    │   ├── autocmds.lua              # Lifecycle events (UserConfig, CursorLine, TextYankPost)
    │   ├── commands.lua              # User commands (:ToggleFormatter, :Copy* clipboard suite, :Sterm/:Vterm/:Fterm/:Tterm terminal suite)
    │   └── workarounds.lua           # Upstream Neovim bug workarounds (Treesitter fold #40290)
    │
    ├── utils/                        # 🧰 LAYER 2: UTILITIES & SERVICES TOOLKIT
    │   ├── init.lua                  # Aggregator exporting _G.Rvim singleton
    │   ├── icons.lua                 # Centralized Nerd Font glyphs catalog
    │   ├── editor.lua                # Root detection, multi-scope file & dir pickers (Oil float), package.json popup, clipboard utilities
    │   ├── elio.lua                  # elio TFM integration: contextual opens, titled float, last-directory memory
    │   ├── lazygit.lua               # RPC-aware Lazygit terminal wrapper preserving origin pane
    │   ├── lualine.lua               # Reactive statusline components (pretty_path, root_dir, macro)
    │   ├── terminal.lua               # Snacks.terminal.toggle wrapper defining :Sterm/:Vterm/:Fterm/:Tterm
    │   └── tabline.lua               # Headless tabline renderer with powerline arrow glyphs
    │   ├── tareas.lua                # TAREA-NNN (per repo) / ISSUE-NNN (per home-repo) notes: shared status cycle (backlog/in-progress/done) and per-state Snacks pickers
    │
    └── plugins/                      # 📦 LAYER 3: PLUGINS ECOSYSTEM
        ├── init.lua                  # vim.pack.add declaration and submodule orchestrator
        ├── ui.lua                    # Solarized Osaka, mini.icons, snacks (dashboard, picker, dim, indent, notifier, scope, zen, scratch, terminal), incline, codediff
        ├── treesitter.lua            # 40+ AST parsers, MDX support, syntax highlighter autocommands
        ├── editor.lua                # Blink.cmp, Conform formatting, mini.pairs, Gitsigns, mini.diff
        ├── lsp.lua                   # Mason tool installer, Blink LSP capability bridge, lsp.enable
        ├── util.lua                  # Oil.nvim (editable directory buffers) and Copilot ghost text
        ├── octohub.lua               # GitHub repository explorer & stats engine (Pickme + Snacks)
        ├── seeker.lua                # Seeker.nvim bidirectional file & grep search bridge (Snacks picker)
        ├── homegrown.lua             # Homegrown.nvim suite (live MD preview, code runner, autotiling, bracket nav, replace)
        ├── render-markdown.lua       # Render-markdown.nvim (Obsidian & GitHub callouts, tables, checkboxes, headers)
        ├── tfm.lua                   # Terminal File Manager integration with elio (/usr/bin/elio)
        ├── nerdy.lua                 # Nerdy.nvim: Nerd Font icon browser over snacks.picker
        ├── bookmarks.lua             # Bookmarks.nvim: SQLite persistent bookmarks + minimal Telescope bridge
        ├── keymaps.lua               # Plugin-dependent keymaps (Snacks pickers, LSP navigation, Git, TFM)
        └── which-key.lua             # Keymap visual popup guide, express root actions (<space>, ,, /, :, w, x, z) & 17 unified suites (b, c, d, e, g, i, l, m, p, Q, r, s, t, v, y, U, ;)
```

---

## ⚡ 3. Boot Lifecycle & Execution Order

```
[bin/rvim]
    │  Sets NVIM_APPNAME="rvim"
    ▼
[init.lua]
    │  1. vim.loader.enable()  ---> Compiles Lua to bytecode & caches &rtp (~/.cache/rvim/luacache)
    │  2. _G.Rvim = require("rvim.utils") ---> Exposes global services singleton
    ▼
[Layer 1: Native Core]
    │  • rvim.config.options   ---> vim.opt, vim.g, experimental UI2
    │  • rvim.config.keymaps   ---> Native keymaps & safe registers ("0, "_), ZR restart, <leader>w format & save, <leader>z writing suite, <leader>q force quit, <leader>Q pickers, <leader>QT theme cycle, <leader>U toggles
    │  • rvim.config.autocmds  ---> TextYankPost, reactive CursorLine
    │  • rvim.config.commands  ---> User commands (:ToggleFormatter, :Copy* suite)
    │  • rvim.config.workarounds -> Upstream patches
    ▼
[Layer 3: Plugins Ecosystem (vim.pack.add)]
    │  Resolves git repositories from ~/.local/share/rvim/site/pack/core/opt/
    │  • ui         ---> Theme, Lualine, Incline, Snacks setup (RVIM banner, 98% edge-to-edge modals)
    │  • treesitter ---> AST grammars & dynamic syntax start
    │  • editor     ---> Blink.cmp engine, Conform formatter, Gitsigns, Mini.pairs
    │  • lsp        ---> Mason package installer, Blink LSP capability injection
    │  • util       ---> Oil.nvim editable directory buffers (edge-to-edge float), GitHub Copilot
    │  • octohub    ---> GitHub repository manager, stats & pickme bridge to snacks
    │  • seeker     ---> Seeker.nvim bidirectional file & grep search bridge (Snacks picker)
    │  • homegrown  ---> Homegrown.nvim utility suite (runner, md preview, autotile, replace)
    │  • render-markdown -> Render-markdown.nvim aesthetic callouts, tables, and badge decorations
    │  • tfm        ---> Terminal File Manager bridge configuring elio with edge-to-edge floating modal
    │  • keymaps    ---> Binds Snacks pickers, LSP definitions, CodeDiff, Lazygit, TFM
    │  • which-key  ---> WhichKey visual menu, express root actions (<space>, ,, /, :, x, z) & 12 interactive suites (b, c, d, e, g, i, m, s, t, v, y, ;)
    ▼
[Layer 4: Late Runtime Overrides (&rtp: after/lsp/)]
       • Loads after/lsp/<server>.lua after lspconfig initializes
```

---

## 🧩 4. In-Depth Layer Breakdown

### Layer 0: Bootstrapping & Caching (`init.lua`)
- **`vim.loader.enable()`**: Compiles all Lua modules on first run into bytecode stored in `~/.cache/rvim/luacache`. On subsequent runs, Neovim validates file modification timestamps and directly loads bytecode, eliminating Lua interpretation overhead and cutting boot time down to < 5 ms.
- **Global Injection `_G.Rvim`**: Initialized immediately after `vim.loader`. Components across the editor access `_G.Rvim.icons` or `_G.Rvim.editor` directly without repeated filesystem lookups via `require()`.

---

### Layer 1: Native Core (`lua/rvim/config/`)
Provides a zero-plugin vanilla editing environment:
- **`options.lua`**:
  - Indentation: 2 spaces (`tabstop = 2`, `shiftwidth = 2`, `expandtab = true`, `smartindent = true`).
  - Persistent undo: `undofile = true`, storing history across reboots in `~/.cache/nvim/undodir`.
  - Native Floating UI (`vim._core.ui2`): Neovim 0.12+ experimental UI capturing command line, messages, and pagers into floating dialogs.
  - Viewports: `scrolloff = 10`, `sidescrolloff = 8`, `cursorline = true`, `termguicolors = true`, clean end-of-buffer (`eob = " "`).
  - Neovide: when running inside Neovide, a random cursor VFX mode per startup (railgun, pixiedust, sonicboom; torpedo, ripple and wireframe listed as commented-out options) with exaggerated particle params (density 20.0, lifetime 1.5, speed 15.0, phase 1.5 and curl 1.0 for railgun), pronounced cursor trail (animation 0.13, trail 0.8), window opacity 0.88 with blurred, shadowed floating windows, and smooth scroll (0.3).
- **`keymaps.lua`**:
  - **Register Isolation**: Remaps destructive deletions (`d`, `x`, `c`) to the black hole register (`"_`), preventing clipboard pollution.
  - **Prioritized Pasting**: `<Space> + p` pastes from register `"0` (the last deliberate yank).
  - **Universal Quick Save**: `<Ctrl> + s` saves the current buffer immediately from any mode (`n`, `i`, `x`, `s`).
  - **Search Highlight Reset**: `<Esc>` in normal mode clears search highlights (`nohlsearch`).
  - **Visual Block Bubble**: `J` and `K` in visual mode slide highlighted blocks up and down with dynamic reindentation (`:m '>+1<CR>gv=gv`).
  - **Window Splits**: `ss` (horizontal), `sv` (vertical), equalization via `<Space> + se` (`<C-w>=`), fast close via `<Space> + sx` (`:close`), navigation via `sh`, `sj`, `sk`, `sl`.
  - **Tabs**: `te` (`:tabedit`), `<Tab>` (next), `<S-Tab>` (previous).
- **`autocmds.lua`**:
  - `TextYankPost`: High-visibility flash on copied text (`vim.highlight.on_yank()`).
  - `CursorLine`: Automatically toggles `cursorline` on only the currently focused window (`WinEnter` / `WinLeave`), eliminating visual clutter.
  - `InsertLeave`: Resets `nopaste` mode upon leaving insert mode.
- **`commands.lua`**: Defines user commands: `:ToggleFormatter`, the `:Copy*` clipboard suite, and registers the terminal commands (`:Sterm`, `:Vterm`, `:Fterm`, `:Tterm`) provided by `utils/terminal.lua`.
- **`workarounds.lua`**: Intercepts `OptionSet` to delete broken Treesitter fold refresh autocmds triggering upstream bug `#40290`.

---

### Layer 2: Services and Utilities (`lua/rvim/utils/`)
Reusable service layer decoupled from plugins:
- **`init.lua`**: Consolidates `icons`, `lualine`, `tabline`, and `editor` into the singleton table `_G.Rvim`.
- **`icons.lua`**: Comprehensive Nerd Font glyph catalog (UI, documents, types, LSP kinds, diagnostics, and git changes) integrated from nvim2k.
- **`editor.lua`**:
  - Project root detection via upward directory traversal looking for markers (`.git`, `lua`, `package.json`, `Makefile`, etc.).
  - `open_package_json()`: Opens project `package.json` in a centered 80% width and height floating modal, with buffer-local `<Esc>` / `q` close handlers.
  - `copy_as_codeblock()`: Formats visual selections into GitHub-ready Markdown blocks with language metadata and line numbers (` ```tsx filename="src/App.tsx" line=42 `).
  - `copy_absolute_path()`: Copies the buffer's absolute path to the system clipboard (`+`), bound single-key at `<leader>a` (Express Root Actions; the primary home, no Shift) and duplicated at `<leader>Y` (outside the `<leader>y` Yank group) as the fastest way to hand a file path to an agent from any buffer.
  - `delete_hidden_buffers()`: Iterates `vim.api.nvim_list_bufs()`, checks visibility against `vim.api.nvim_list_wins()`, and safely closes inactive unedited buffers.
  - `toggle_formatter()`: Toggles buffer-local variable `vim.b[bufnr].disable_autoformat` (vestigial since format-on-save was removed in 2026-11; kept for `:ToggleFormatter` compatibility).
  - Path permalinks: `yank_relative_path_with_line()` and `yank_absolute_path_with_line()` format paths with standard `#L{line}` suffixes; both accept optional `start_line`/`end_line` to emit ranges (`#L12-L19`), and `copy_relative_path_with_line()` / `copy_absolute_path_with_line()` do the same for `:line` paths (`path:12-19`).
  - Git clipboard helpers: `copy_branch_name()`, `copy_commit_hash()` (short `HEAD`), and `copy_word_under_cursor()` copy to the system clipboard.
  - `pick_tabs()`: Snacks picker listing every tabpage with its listed buffers, marked current tab, confirming jumps to the selected tab (Snacks core has no tabs source).
- **`elio.lua`**: elio integration layer over `tfm.nvim` (`plugins/tfm.lua` holds the binary registration and window geometry):
  - `open(dir, open_mode)`: resolves the open directory (explicit dir, else the current file's directory, else `cwd`), remembers it, delegates to `tfm.open`, then polishes the float.
  - Float polish: border title with the resolved directory (`title_pos = "center"`) and `laststatus = 0` while elio is on screen, restored on `TermClose`/`BufWipeout`.
  - Last-directory memory: persisted in `stdpath("state")/rvim_elio_dir`; `last()` reopens it, stale or deleted paths are ignored.
  - `vaults()`: opens elio directly at the vaults root (`/z/vaults`), the daily companion of the vaults suite.
  - Repos: `<Space> + eR` opens elio directly at the repos root (`/z-home-repos`) via `open("/z-home-repos")`.
- **`tareas.lua`**: task notes `TAREA-NNN` under a central root with one subfolder per repository (created in the buffer's repo, or in a repo picked from the repos root `/z-home-repos/repos`, `vim.g.rvim_repos_dir`), and issue notes `ISSUE-NNN` under a parallel root with one subfolder per home-repo picked from the `HR-*` directories of `/z-home-repos` (`vim.g.rvim_home_repos_dir`). Both share the first line `Estado: backlog|in-progress|done` (default `backlog`; legacy `idea`/`plan`/`hecha`/`no` still classify and the cycle migrates them), a `Repo:` owner line, and Snacks pickers per state (backlog, in-progress, done) listing `owner · KIND-NNN · status · title`. Every save under either root auto-commits and pushes one private notes vault (`setup_autocommit()`, hooked from `config/autocmds.lua`): the common parent of the two roots (e.g. `~/z/vaults`) holds a single git repo, git-inited on the first save with a whitelist `.gitignore` tracking only `rf-tareas/` and `rf-issues/`, then a silent background `git add -A && git commit && git push` per save against the private remote `https://github.com/robert-flo/rf-notes.git` (`vim.g.rvim_notes_remote` overrides it). If an ancestor directory is already a git repo, the sync does nothing rather than polluting it.
- **`lazygit.lua`**:
  - Preserves `origin_win` before opening LazyGit in a floating terminal.
  - Implements an IPC mechanism using Neovim's active socket (`nvim --server "$NVIM"`). When a file is selected inside LazyGit (`e`), it signals Neovim to refocus `origin_win` and open the file in the existing pane.
- **`lualine.lua`**: Provides `pretty_path()` (path truncation with `…`), `root_dir()` (context-aware project basename display), and `macro_recording()` indicator.
- **`tabline.lua`**: Renders clickable tab headers using powerline triangles (``, ``) and buffer icons.

---

### Layer 3: Plugins Ecosystem (`lua/rvim/plugins/`)
Managed natively via `vim.pack.add` using pinned hashes in `nvim-pack-lock.json`:
- **`init.lua`**: Declaratively registers all 36 core plugins via GitHub URLs and executes plugin setup modules in strict sequential order.
- **`ui.lua`**:
  - `solarized-osaka.nvim`: Vivid, transparent color scheme.
  - `mini.icons`: Lightweight icons library with `mock_nvim_web_devicons()`.
  - `snacks.nvim`: Notifier (compact style: 2s timeout, per-level icons, level/age sort), statuscolumn, rainbow indent guides (`SnacksIndent1..8` + `▍`), Treesitter-scope dim (5-20 lines, siblings), word highlight, scope textobjects and jumps (`ii`/`ai`, `[a`/`]a`), zen mode (hides statusline/tabline; zoom without backdrop), scratch buffers (120×40 float, `<CR>` executes Lua via `Snacks.debug.run` or a filetype runner), terminal module (floating, rounded border), prompt-in-title input and picker with per-source layouts (horizontal files/buffers/git with 60% preview, compact palette for commands/notifications/history, `ivy_split` help/man), and declarative multi-pane startup dashboard (RVIM ANSI shadow banner, dynamic time greeting, cursor hiding/virgulillas suppression, Solarized Osaka theme synchronization, fast navigation/maintenance keys, dependency-free ANSI color swatch with optional `colorscript -e square`, wttr.in weather telemetry, GitHub CLI notifications, issues, PRs, and live git status).
  - `incline.nvim`: Subtle floating pill in the top-right corner of each window displaying filename and modified status.
  - `codediff.nvim`: Two-way interactive diff comparison viewer.
  - `lualine.nvim`: Statusline configured with mode, branch, root directory, pretty path, macro status, diagnostics, and git hunks.
- **`treesitter.lua`**:
  - Installs 45+ grammars (`astro`, `bash`, `c`, `cmake`, `cpp`, `css`, `diff`, `fish`, `gitignore`, `go`, `graphql`, `groovy`, `html`, `http`, `java`, `javascript`, `jsdoc`, `json`, `kotlin`, `lua`, `luadoc`, `luap`, `markdown`, `markdown_inline`, `php`, `printf`, `properties`, `python`, `qmljs`, `query`, `regex`, `rust`, `scss`, `sql`, `svelte`, `toml`, `tsx`, `typescript`, `vim`, `vimdoc`, `xml`, `yaml`) when `tree-sitter` CLI is available (with automatic Mason deferred fallback and `treesitter-autoinstall.nvim` for unknown filetypes).
  - Registers filetype and language mappings for MDX (`markdown`) and QML (`qmljs`).
  - Automatically starts highlighter and indentation expression on `FileType` events.
  - Binds `PackChanged` event to run `TSUpdate`.
- **`editor.lua`**:
  - `blink.cmp`: High-performance completion engine written in Rust, configured with auto-brackets, cmdline completion, and `Rvim.icons.kinds`. Manual trigger via `<C-g>` (`show` / `show_documentation` / `hide_documentation`); the preset's `<C-space>` auto-trigger is disabled.
  - `conform.nvim`: Explicit-only formatting pipeline (no format-on-save; `:w` writes without formatting) with `oxfmt` (falls back to `prettierd` and `prettier`), `stylua`, `shfmt`, `fish_indent`, `clang-format` (C/C++), `ktlint` (Kotlin), `google-java-format` (Java), `xmlformatter` (XML / Android layouts), `npm-groovy-lint` (Gradle / Groovy), and `black` / `ruff_format` (Python).
  - `mini.pairs`: Autocloses parentheses, quotes, and markdown backticks, with Treesitter string node awareness.
  - `gitsigns.nvim`, `mini.diff` & `gitlinker.nvim`: Git hunk indicators in the signcolumn, inline diff overlays (`<Space> + gd`), line/buffer blame (`<Space> + gb` / `<Space> + gB`), blamed commit diff view (`<Space> + go`), hunk/buffer staging (`<Space> + gh` / `<Space> + gs`), GitHub URL copying (`:GitLink` / `<Space> + yg`), and diff-mode-aware hunk jumps (`]e` / `[e` via Gitsigns on_attach).
  - `nvim-highlight-colors`: Real-time color preview (hex, rgb, hsl).
  - `todo-comments.nvim`: Highlights and searches `TODO:`, `FIXME:`, `NOTE:` tags.
- **`lsp.lua`**:
  - `mason.nvim` & `mason-tool-installer.nvim`: Automates installation of LSP servers, linters, and formatters (`vtsls`, `lua-language-server`, `prettier`, `oxlint`, `rust-analyzer`, `kotlin-language-server`, `ktlint`, `jdtls`, `google-java-format`, `lemminx`, `xmlformatter`, `bash-language-server`, `pyright`, `clangd`, `clang-format`, etc.).
  - Bridges Blink.cmp completion capabilities into all LSP servers via `vim.lsp.config("*", ...)`.
  - Enables active language servers (`eslint`, `oxlint`, `lua_ls`, `cssls`, `vtsls`, `tailwindcss`, `glsl_analyzer`, `rust_analyzer`, `clangd`, `bashls`, `pyright`, `kotlin_language_server`, `jdtls`, `lemminx`, `qmlls`).
- **`util.lua`**:
  - `oil.nvim`: File manager that lets you edit filesystem directories just like normal text buffers (`sf`).
  - `copilot.lua`: Inline AI code completion suggestions with `<C-l>` accept.
- **`octohub.lua`**:
  - `octohub.nvim`: Manages and explores GitHub repositories directly inside Neovim, caching repositories, stats, and contribution graphs.
  - `pickme.nvim`: Bridges picker requests directly to `snacks.picker` for unified fuzzy search and selection.
  - `nerdy.nvim`: Nerd Font icon browser (`:Nerdy list` / `:Nerdy recents`) rendered through the auto-detected `snacks.picker` provider; keeps up to 80 recently used icons.
  - `utils.nvim`: Provides asynchronous shell execution, caching, and notification utilities.
- **`seeker.lua`**:
  - `seeker.nvim`: Bidirectional search bridge between file lists and ripgrep queries in `snacks.picker`. Pressing `<Ctrl> + e` switches between matched files and a ripgrep search restricted to those exact files.
- **`homegrown.lua`**:
  - `homegrown.nvim`: Lightweight, zero-dependency suite providing real-time browser markdown preview without external servers (`:MDPreview`), asynchronous code runner (`:Runner`), aspect-ratio window autotiling (`:AutoTile`), project-wide search and replace (`:Replace`), git root switcher (`:RootDir`), and conflict/line bracket motions (`[x`/`]x`, `[<space>`/`]<space>`).
- **`render-markdown.lua`**:
  - `render-markdown.nvim`: In-buffer and Snacks picker preview document renderer. Formats callouts, boxes, checkboxes, Unicode tables, and headers with live concealment and no line numbers in picker previews.
- **`tfm.lua`**:
  - `tfm.nvim`: Integrates the high-speed terminal file manager `/usr/bin/elio` via `--chooser-file`. Automatically configures `:Tfm`, `:TfmSplit`, `:TfmVsplit`, `:TfmTabedit` commands, interactive in-buffer split overrides (`<C-v>`, `<C-x>`, `<C-t>`), and full-width 98% height floating modal matching the editor design language.
- **`bookmarks.lua`**: Persistent line bookmarks via `heilgar/bookmarks.nvim` with SQLite storage (`stdpath("data")/rvim_bookmarks.db`, `default_mappings = false`), project-root anchoring, runtime branch-scope toggle (`BookmarksToggleBranchScope`), named bookmark lists, and a minimal dedicated Telescope setup (`load_extension("bookmarks")`) loaded lazily on first picker use. Dependencies added alongside: `sqlite.lua`, `plenary.nvim`, `telescope.nvim`.

- **`keymaps.lua`**: Binds all plugin-dependent keys (Snacks file/grep pickers `;f`/`;r`, document symbols `;s`, recent files `;o`, buffers `\\`, LSP navigation `gd`/`gr`/`K`, CodeLens, formatting `<Space> + F`, TFM `;t`).
- **`which-key.lua`**:
  - `which-key.nvim`: Floating keymap visual guide with modern layout, centered alignment, and Nerd Font icons.
  - Complete Git Suite (`<Space> + g`): Provides the interactive Git dashboard with top-level actions (`gb`, `gB`, `gO`, `gs`, `gH`, `gd`, `gD`, `gg`, `gp`, `gP` git pull with hot buffer reload, `gm`, `gS`, `gI`, etc.), GitHub issue/PR submenus (`<Space> + gh`), Octohub repository browsing (`<Space> + go`), and Gitsigns visual toggles (`<Space> + gt`).
  - Complete Explorer & Files Suite (`<Space> + e`)  - Pickers Suite (`<Space> + ;`): absorbs nvim2k's f-suite gaps as direct Snacks.picker calls: `;d` Project Dirs (`projects`), `;L` Location List (`loclist`), `;O` Grep Open Buffers (`grep_buffers`), `;P` All Pickers (`pickers`), `;q` Quickfix List (`qflist`), and `;Z` Zoxide (`zoxide`; requires the zoxide binary on PATH). nvim2k's `fx` Close except current is not ported because rvim already ships the identical command (`%bd|e#|bd#`) as `<Space> + bo` (Close Other Buffers). Format Code moved from `<Space> + f` to `<Space> + cf` (both roots, `f` and `F`, were removed on 2026-11-22, including a stray `<Space> + f` duplicate that had survived in keymaps.lua), freeing the f root; nvim2k's f1-f9 `:LualineBuffersJump` buffer jumps are not integrated since rvim's lualine/tabline do not include the buffers component.
  - Complete Code Suite (`<Space> + c`): aligned with nvim2k's c suite. New entries: `<Space> + cF` Fix Tabs (`:retab`), `<Space> + cs` Source File (`:source %`), `<Space> + cl` Clean Empty Lines (`:g/^\s*$/d`), and `<Space> + cc` Highlight Colors (`:HighlightColors toggle` over nvim-highlight-colors; homegrown's highlighter option stays off). Nothing deleted by the alignment: Run CodeLens moved to `<Space> + cL` and LSP Info moved to `<Space> + cI` (which-key.lua and the keymaps.lua duplicate). Visual mode gains `<Space> + cS` Sort Desc, `<Space> + ci` Sort Case Insensitive, `<Space> + cs` Sort Asc, `<Space> + cu` Unique (`:'<,'>!uniq`), and `<Space> + cx` Execute Lua (`:'<,'>lua`). nvim2k's `cR` Reload Configs is not ported because rvim's `:restart` (`ZR`/`;x`/`;X`) covers it and `cR` stays Rename File; `cd` Root Directory is not ported because rvim ships the identical command (`:RootDir`) at `<Space> + cD`, so `cd` keeps Line Diagnostics.
  - Root express cleanup (2026-11-22): the root keeps only express lanes. Removed `<Space> + C`/`D` Change/Delete to EOL (the native `C`/`D` are one keystroke sooner), the root Format entries `<Space> + f`/`F` (format lives at `<Space> + w` and the `<Space> + cf` duplicate), the desc-less `<Leader>P` (`"0P` paste-before, exact duplicate of `pY`) and the six stray `Leader>c`/`C`/`d`/`D` safe-register duplicates surviving in `lua/rvim/config/keymaps.lua` (same `"_` semantics, removed with the rest), and `<Space> + S` Select Scratch (`. Toggle Scratch` stays as the single root scratch). `<Space> + x` Format Save & Quit stays at the user's request. Kept untouched: `, . / : ? 🚀 o O q u w x`.
: Oil floating explorer (`ee`), elio/TFM routes (`et`/`el`, `es`, `ev`, `eT`, `e.`, and `eR` opening elio at the repos root `/z-home-repos`), alternate buffer jump (`ea` via `:b#`), the Edit Configs submenu (`ec`: fish, git, Ghostty, niri, herdr, Neovim init, rvim plugin list and keymaps) with three pickme file pickers (`ecc` Neovim config dir, `eccP` `stdpath("data")/site/pack`, `eccL` `stdpath("state")`), README (`em`), repo Markdown search (`eM`), `/z/` and `$HOME` pickers (`ez`, `eh`), Ranger (`er`), `package.json` (`ep`), and `:enew` (`en`).
  - `co-author.nvim`: Fuzzy picker integrating with `snacks.picker` to insert co-authors from repository commit history (`<Space> + gC`).

---

### Layer 4: Late LSP Runtime Overrides (`after/lsp/`)
Neovim automatically evaluates the `after/` directory at the end of its startup cycle. Files named `<server>.lua` in `after/lsp/` automatically inject fine-tuned settings into their corresponding LSP servers:
- **`clangd.lua`**: Sets UTF-16 offset encoding (`offsetEncoding = { "utf-16" }`) to eliminate client-server offset mismatches, enables background AST indexing, Clang-Tidy static analysis, IWYU header insertion, and detailed completion documentation for C/C++ and Android NDK.
- **`vtsls.lua`**: Enables inlay hints (enum member values, return types, parameter names), automatic import updating on file move, and optimizes semantic tokens.
- **`lua_ls.lua`**: Configures Neovim runtime library indexing (`vim.env.VIMRUNTIME`), enables inlay hints, and silences noise for internal variables (`_*`).
- **`oxlint.lua`**: Configures the ultra-fast Rust-based linter daemon with `--lsp`.
- **`cssls.lua`**: Silences empty rule lint warnings for CSS, SCSS, and Less.

---

## 🔒 5. Keymap Rules & Mental Model

1. **Space Leader (`<Space>`)**:
   - Reserved for major actions, formatting, diagnostics, safe destructive operations, and git commands:
   - `<Space> + q`: Force quit all buffers immediately without saving (`:qa!<CR>`)
   - `<Space> + QT`: Cycle theme (Clavis Light -> Solarized Osaka -> Onedark -> Blade Runner); the last chosen theme persists across restarts (falls back to Solarized Osaka), chosen manually, no Clavis dependency
   - Theme refinements (`rvim.theme.highlights`): nvim2k-ported highlight block (transparent backgrounds + fixed Search/Cursor/Visual colors) re-applied via `ColorScheme` autocmd on transparent dark themes (`solarized-osaka`, `onedark`); opaque dark themes (`blade-runner`, `#141A28` for Ghostty bloom shader) and Clavis Light keep their own opaque values and native palettes. Theme mode (dark/light) is decided by the active theme's identity, never by `vim.o.background`: consumers read `rvim.theme.highlights.is_dark()` via `get_current_mode()`, and `apply()` syncs `background` to the active theme so switches outside `set_theme` (colorscheme picker) leave no stale light/dark state; groups the light theme paints with an opaque light float background (`WhichKeyNormal`, `WhichKeyBorder`, `WhichKeyTitle`, `FloatTitle`, `SnacksPickerBorder`, `SnacksPickerTitle`) are re-linked to their float parents in dark mode so no stale light value survives the switch
   - `<Space> + Q*`: Snacks pickers suite (autocmds, colorschemes, keymaps, marks, man, treesitter, ...)
   - `<Space> + v*`: Vaults suite over the Obsidian vaults in `/z/vaults/` (vault pickers, daybook daily notes with date offsets, todo navigation and marking, note commit)
   - `<Space> + zr` (and `ZR`): Reload / restart Neovim session (`:restart<CR>`)
   - `<Space> + zR`: Force restart Neovim discarding unsaved buffers (`:restart +qall!<CR>`)
   - `<Space> + ca`: Code actions
   - `<Space> + cr`: Rename symbol
   - `<Space> + p`: Safe paste from register `"0`
   - `<Space> + gb` / `gB` / `go` / `gs` / `gh` / `gd`: Git blame, blamed commit view, staging, and MiniDiff overlay
2. **Direct Prefix Keys (No Space)**:
   - Reserved for ultra-fast, high-frequency navigation:
   - `;f` (files), `;r` (live grep), `\\` (open buffers), `;;` (resume search), `;g` (lazygit), `;t` (elio terminal file manager)
   - `sf` (oil file explorer)
   - `ss` / `sv` (horizontal/vertical split), `sh`/`sj`/`sk`/`sl` (focus navigation)
   - `te` (new tab), `<Tab>` / `<S-Tab>` (cycle tabs)
   - `gd` (definition), `gr` (references), `K` (hover doc)

---

## 🛠️ 6. Maintenance & Extension Playbook

- **Add or change native settings**: Edit `lua/rvim/config/options.lua`.
- **Add native keymaps**: Edit `lua/rvim/config/keymaps.lua`.
- **Install a new plugin**:
  1. Add `{ src = gh("owner/repo") }` to `vim.pack.add` in `lua/rvim/plugins/init.lua`.
  2. Configure it in its respective category file (`ui.lua`, `editor.lua`, etc.).
  3. Lock the commit hash in `nvim-pack-lock.json`.
- **Add or fine-tune an LSP server**:
  1. Add to `ensure_installed` in `lua/rvim/plugins/lsp.lua`.
  2. Add the server name to `vim.lsp.enable({ ... })`.
  3. Create `after/lsp/<server_name>.lua` to supply custom server settings.
- **Syncing with upstream**:
  Because code divergence is strictly restricted to the `rvim` namespace, upstream changes from Craftzdog can be incorporated via git patch or merge with minimal conflict resolution.
