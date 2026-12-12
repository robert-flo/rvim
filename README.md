# rvim

Modular, ultra-fast, and isolated Neovim configuration (`NVIM_APPNAME="rvim"`), crafted upon Craftzdog's high-performance architecture using Neovim 0.12+ with native `vim.pack.add` package management.

For the in-depth architectural breakdown, lifecycle diagrams, and design decisions, refer to [ARCHITECTURE.md](ARCHITECTURE.md).

---

## 🚀 Installation & Usage

```bash
# Clone the repository
git clone https://github.com/robert-flo/rvim.git ~/.config/rvim

# Run installation script (symlinks binaries and configurations)
cd ~/.config/rvim
./install.sh

# Launch rvim
rvim
```

---

## ⌨️ Complete Keymaps Reference

> ⚠️ **Keymap Rules**:
> - **`<Space>` Leader**: Press Space first, then the following key (e.g., `<Space> + f`).
> - **Direct Keys**: Pressed sequentially without Space (e.g., `;r` is typed directly as `;` followed by `r`).

---

### ⚡ 1. Daily Essentials

| Space? | Keymap | Action |
| :---: | :--- | :--- |
| ✅ **YES** | **`<Space> + <Space>`** | **Repo Files & Dirs** (Files $\to$ Buffer, Dirs $\to$ Oil.nvim float) |
| ✅ **YES** | **`<Space> + ,`** | **List open buffers** (`Snacks.picker.buffers`) |
| ✅ **YES** | **`<Space> + /`** | **Search History** fuzzy picker (`Snacks.picker.search_history`) |
| ✅ **YES** | **`<Space> + :`** | **Command History** fuzzy picker (`Snacks.picker.command_history`) |
| ✅ **YES** | **`<Space> + w`** | **Format & Save** active buffer (Conform + `:w`) |
| ✅ **YES** | **`<Space> + x`** | **Format, Save & Quit** all modified buffers (Conform + `:xa`) |
| ✅ **YES** | **`<Space> + q`** | **Force Quit** all buffers without saving (`:qa!`) |
| ✅ **YES** | **`<Space> + ;x`** / **`ZR`** | **Reload / Restart** Neovim restoring session (`:restart`) |
| ✅ **YES** | **`<Space> + ;X`** | **Force Restart** Neovim discarding unsaved buffers (`:restart +qall!`) |
| ✅ **YES** | **`<Space> + T`** | **Tareas & Issues** suite: new TAREA (current repo or picked from `/z-home-repos/repos`), new ISSUE (current or picked home-repo), per-state pickers, cycle status (`utils.tareas`) |
| ❌ **NO** | **`;f`** | **Repo Files & Dirs** anchored to repo root (`editor.pick_repo_files_and_dirs`) |
| ❌ **NO** | **`;M`** | **Repo Markdown Files** (`editor.pick_markdown_files`) |
| ❌ **NO** | **`;z`** | **Drive /z/** files & directories (`editor.pick_z_drive`) |
| ❌ **NO** | **`;H`** | **Home ~/** files & directories (`editor.pick_home_dir`) |
| ❌ **NO** | **`;a`** | **Seeker Files** with `<C-e>` toggle to grep (`:Seeker files`) |
| ❌ **NO** | **`;F`** | **Seeker Git Files** (`:Seeker git_files`) |
| ❌ **NO** | **`;G`** | **Seeker Grep** (`:Seeker grep`) |
| ❌ **NO** | **`;W`** | **Seeker Grep Word** under cursor / selection (`:Seeker grep_word`) |
| ❌ **NO** | **`;r`** | **Live Grep** across project text (`Snacks.picker.grep`) |
| ❌ **NO** | **`;s`** | **Document Symbols** / outline fuzzy picker (`Snacks.picker.lsp_symbols`) |
| ❌ **NO** | **`;o`** | **Recent files** picker (`Snacks.picker.recent`) |
| ❌ **NO** | **`sf`** | **Floating file explorer** (`Oil.nvim`) |
| ❌ **NO** | **`\\`** / **`;b`** | **List open buffers** (`Snacks.picker.buffers`) |
| ❌ **NO** | **`;;`** | **Resume** last closed search picker |
| ❌ **NO** | **`;w`** | **Grep word** under cursor (`Snacks.picker.grep_word`) |
| ❌ **NO** | **`;l`** | **Buffer Lines** search in active file (`Snacks.picker.lines`) |
| ❌ **NO** | **`;m`** | **Git Status** modified files picker (`Snacks.picker.git_status`) |
| ❌ **NO** | **`;T`** | **Todo Comments** project picker (`Snacks.picker.todo_comments`) |
| ❌ **NO** | **`]t`** / **`[t`** | Jump to next / previous **TODO / FIXME comment** in buffer |
| ❌ **NO** | **`;g`** | **Open Lazygit** in integrated floating terminal |
| ✅ **YES** | **`<Space> + u`** | **Undo History** visual tree picker (`Snacks.picker.undo`) |
| ✅ **YES** | **`<Space> + ?`** | **Help Documentation** tags picker (`Snacks.picker.help`) |
| ❌ **NO** | **`<Ctrl> + s`** | **Quick save** file from any mode (Normal, Insert, Visual) |
| ❌ **NO** | **`<Esc>`** | **Clear search highlights** (`nohlsearch`) |
| ❌ **NO** | **`gcc`** | Toggle line comment |
| ❌ **NO** | **`gc`** *(Visual)* | Toggle block comment |
| ❌ **NO** | **`ss`** | Split window horizontally (`:split`) |
| ❌ **NO** | **`sv`** | Split window vertically (`:vsplit`) |
| ✅ **YES** | **`<Space> + ss`** | **AutoTile split** by aspect ratio (`:AutoTile`; nvim2k carries it at `sa`) |
| ✅ **YES** | **`<Space> + se`** | Equalize all split window dimensions (`<C-w>=`) |
| ✅ **YES** | **`<Space> + sx`** | Close current split window (`:close`) |
| ❌ **NO** | **`sh`** / **`sj`** / **`sk`** / **`sl`** | Focus window Left / Down / Up / Right |
| ❌ **NO** | **`te`** | Open new clean tab (`:tabedit`) |
| ❌ **NO** | **`<Tab>`** / **`<S-Tab>`** | Switch to next / previous tab |
| ❌ **NO** | **`[x`** / **`]x`** | Jump to previous / next **Git merge conflict marker** |
| ❌ **NO** | **`[<space>`** / **`]<space>`** | Insert blank line above / below cursor without moving |

---

### 🔍 1.1 Pickers Suite (`<Space> + ;`) & Express Shortcuts (`;*`)

#### 🎯 The Two-Tier Architecture

```text
┌─────────────────────────────────────────────────────────────────┐
│  Tier 1: Interactive Discovery Hub (Which-Key)                  │
│  <Space> + ;                                                    │
│  → Visual, documented, colored, and grouped under " Pickers"   │
└─────────────────────────────────┬───────────────────────────────┘
                                  │ 1:1 Key & Function Parity
┌─────────────────────────────────▼───────────────────────────────┐
│  Tier 2: Express Muscle-Memory Shortcuts                        │
│  Direct ;* (e.g. ;f, ;r, ;s, ;b, ;w, \\)                        │
│  → Instant 2-key execution without pressing Space               │
└─────────────────────────────────────────────────────────────────┘
```

#### 📋 Complete Parity Matrix

Every single action in the Pickers suite shares the identical key mnemonic between Which-Key and the direct shortcut:

| Which-Key (`<Space> + ;`) | Express Shortcut | Action | Description |
| :--- | :---: | :--- | :--- |
| **`<Space> + ;;`** | **`;;`** | **Resume Picker** | Reopens last closed search picker session |
| **`<Space> + ;b`** | **`;b`** / **`\\`** | **List Buffers** | Fuzzy search open buffers (jumps to existing window) |
| **`<Space> + ;c`** | **`;c`** | **Incoming Calls** | LSP incoming call hierarchy |
| **`<Space> + ;e`** | **`;e`** | **Diagnostics** | Project diagnostic errors and warnings |
| **`<Space> + ;f`** | **`;f`** | **Repo Files & Dirs** | Search repo root; opens files in buffer or dirs in floating Oil.nvim |
| **`<Space> + ;M`** | **`;M`** | **Repo Markdown** | Search all `.md` and `.markdown` files anchored to repo root |
| **`<Space> + ;z`** | **`;z`** | **Drive /z/** | Search all files and directories across `/z/` with Oil integration |
| **`<Space> + ;H`** | **`;H`** | **Home ~/** | Search all files and directories across `$HOME` with Oil integration |
| **`<Space> + ;a`** | **`;a`** | **Seeker Files** | File search with instant `<C-e>` bidirectional toggle to ripgrep |
| **`<Space> + ;F`** | **`;F`** | **Seeker Git Files** | Git-tracked file search with Seeker mode toggling |
| **`<Space> + ;G`** | **`;G`** | **Seeker Grep** | Ripgrep search with instant `<C-e>` toggle back to file list |
| **`<Space> + ;W`** | **`;W`** | **Seeker Grep Word** | Seeker search for word under cursor or visual selection |
| **`<Space> + ;g`** | **`;g`** | **Lazygit** | Launch integrated floating Lazygit terminal |
| **`<Space> + ;h`** | **`;h`** | **Git Diff Hunks** | Interactive Git diff hunks picker |
| **`<Space> + ;n`** | **`;n`** | **Notifications** | View Snacks notification history |
| **`<Space> + ;o`** | **`;o`** | **Recent Files** | Search recently opened files |
| **`<Space> + ;r`** | **`;r`** | **Live Grep** | Search project text with ripgrep (`Snacks.picker.grep`) |
| **`<Space> + ;s`** | **`;s`** | **Document Symbols** | Fuzzy search functions, variables, classes |
| **`<Space> + ;w`** | **`;w`** | **Grep Word** | Grep word under cursor across repository |
| **`<Space> + ;l`** | **`;l`** | **Buffer Lines** | Fuzzy search text within current file |
| **`<Space> + ;m`** | **`;m`** | **Git Status** | List modified/staged files with live diff preview |
| **`<Space> + ;C`** | **`;C`** | **Commands** | Fuzzy search and run Neovim & plugin commands |
| **`<Space> + ;u`** | **`;u`** | **Undo History** | Visual interactive undo tree explorer |
| **`<Space> + ;d`** | — | **Project Dirs** | Recent projects and directories history (Snacks `projects`) |
| **`<Space> + ;L`** | — | **Location List** | Navigate the current location list |
| **`<Space> + ;O`** | — | **Grep Open Buffers** | Grep limited to the currently open buffers |
| **`<Space> + ;P`** | — | **All Pickers** | Picker of pickers: browse every Snacks source |
| **`<Space> + ;q`** | — | **Quickfix List** | Navigate the quickfix list |
| **`<Space> + ;Z`** | — | **Zoxide** | Jump directories via zoxide history (requires the zoxide binary) |
| **`<Space> + ;t`** | **`;t`** | **Terminal File Manager** | Launch integrated floating Elio file manager (`:Tfm`) |
| **`<Space> + ;T`** | **`;T`** | **Todo Comments** | Search `TODO`, `FIXME`, `HACK`, `WARN`, `NOTE` across project (`Snacks.picker.todo_comments`) |
| **`<Space> + ;?`** | **`;?`** | **Help Tags** | Fuzzy search official Neovim documentation |

#### 🎨 Visual Layout in Which-Key

```text
                Pickers
; → Resume Picker       M → Repo Markdown Files
a → Seeker Files        o → Recent Files
b → List Buffers        r → Live Grep
c → Incoming Calls
C → Commands            s → Document Symbols
e → Diagnostics         u → Undo History
f → Repo Files & Dirs   w → Grep Word
F → Seeker Git Files    W → Seeker Grep Word
g → Lazygit             z → Drive /z/ (Files & Dirs)
G → Seeker Grep         H → Home ~/ (Files & Dirs)
h → Git Diff Hunks      ? → Help Tags
l → Buffer Lines        t → Terminal File Manager (Elio)
m → Git Status          T → Todo Comments
n → Notifications
```

---

### 🚀 1.2 Express Root Actions (`<Space>` + Single Key)

High-productivity single-stroke actions accessible directly at the root of Which-Key:

| Keymap | Which-Key Label | Action | Description |
| :--- | :---: | :--- | :--- |
| **`<Space> + <Space>`** | `🚀 Repo Files & Dirs` | **Repo Files & Dirs** | Search repo root files & dirs (Dirs $\to$ Oil float, Files $\to$ Buffer) |
| **`<Space> + a`** | `a Copy Absolute Path` | **Copy Absolute Path** | Copy the buffer's absolute path to the OS clipboard (`+`) in one key, no Shift (twin at `<Space> + Y`); the fast hand-this-path-to-an-agent move, a TAREA note included |
| **`<Space> + ,`** | `, Buffers` | **Open Buffers** | Ergonomic right-hand buffer picker (`Snacks.picker.buffers`) |
| **`<Space> + /`** | `/ Search History` | **Search History** | Interactive fuzzy search of past search patterns (`Snacks.picker.search_history`) |
| **`<Space> + :`** | `: Command History` | **Command History** | Interactive fuzzy search of recent `:` commands (`Snacks.picker.command_history`) |
| **`<Space> + T`** | `T Tareas & Issues` | **Tareas & Issues** | TAREA-NNN per repo + ISSUE-NNN per home-repo (`utils.tareas`): `Ta` cycle, `Tb`-`Tf` tasks and `Tm`-`Tq` issues (new ×2, backlog, progress, done), saves auto-commit the vault |
| **`<Space> + w`** | `w Format & Save` | **Format & Save** | Format active buffer with Conform and write it (`conform.format()` + `:w<CR>`) |
| **`<Space> + x`** | `x  Format, Save & Quit` | **Format, Save & Quit** | Format active buffer, write all modified buffers and exit Neovim (`:xa<CR>`) |
| **`<Space> + py`** / **`pY`** | `p / P Paste` | **Safe Paste** | Paste from register `0`, immune to deletions |
| **`<Space> + o`** / **`O`** | `o / O Clean Line` | **Clean Line** | Insert new line above/below without continuing comments |
| **`<Space> + u`** | `u Undo History` | **Undo Tree** | Visual interactive undo tree history (`Snacks.picker.undo`) |
| **`<Space> + ?`** | `? Help Tags` | **Help Docs** | Search Neovim documentation tags (`Snacks.picker.help`) |
| **`<Space> + .`** | `. Toggle Scratch` | **Toggle Scratch** | Toggle a 120×40 floating scratch buffer; `<CR>` executes it as Lua (`Snacks.debug.run`) or with its filetype runner (python/node/bash) |

---

### 📝 2. Editing & Safe Clipboard Registers

| Space? | Keymap | Mode | Action |
| :---: | :--- | :---: | :--- |
| ✅ **YES** | **`<Space> + py`** | Normal / Visual | **Paste last yank**: uses register `0`, ignoring deletions with `d` or `x` |
| ✅ **YES** | **`<Space> + pY`** | Normal | Paste before cursor from register `0` |
| ✅ **YES** | **`<Space> + c`** | Visual | Change text into black hole register (`"_c`) without overwriting clipboard |
| ✅ **YES** | **`<Space> + d`** | Visual | Delete text into black hole register (`"_d`) |
| ✅ **YES** | **`<Space> + o`** | Normal | Insert clean line below without auto-continuing comments |
| ✅ **YES** | **`<Space> + O`** | Normal | Insert clean line above without auto-continuing comments |
| ✅ **YES** | **`<Space> + cc`** | Visual | Copy selection formatted as Markdown code block |
| ❌ **NO** | **`x`** | Normal | Delete single character into black hole register (`"_x`) |
| ❌ **NO** | **`dw`** | Normal | Delete word backward without polluting clipboard (`vb"_d`) |
| ❌ **NO** | **`<Ctrl> + a`** | Normal | Select entire buffer (`gg<S-v>G`) |
| ❌ **NO** | **`<Ctrl> + s`** | Any | Save file immediately (`:w<CR>`) and return to normal mode |
| ❌ **NO** | **`J`** | Visual | Move selected block down 1 line maintaining indentation (`:m '>+1<CR>gv=gv`) |
| ❌ **NO** | **`K`** | Visual | Move selected block up 1 line maintaining indentation (`:m '<-2<CR>gv=gv`) |
| ❌ **NO** | **`+`** / **`-`** | Normal | Increment / decrement number under cursor |
| ❌ **NO** | **`<Ctrl> + m`** | Normal | Jump forward in jumplist |

---

### 📋 2.1 Yank & Path Clipboard Suite (`<Space> + y`)

Comprehensive clipboard operations integrated with WhichKey and user commands:

| Space? | Keymap | Mode | User Command / Helper | Description |
| :---: | :--- | :---: | :--- | :--- |
| ✅ **YES** | **`<Space> + yf`** | Normal | `yank_relative_path_with_line()` | **Relative Path (`#L<line>`)** for AI agents (e.g. `lua/rvim/config/options.lua#L12`) |
| ✅ **YES** | **`<Space> + yp`** | Normal | `yank_absolute_path_with_line()` | **Absolute Path (`#L<line>`)** for AI agents (e.g. `/home/.../options.lua#L12`) |
| ✅ **YES** | **`<Space> + yl`** | Normal | `:CopyRelativePathWithLine` | **Relative Path (`:line`)** (e.g. `lua/rvim/plugins/which-key.lua:42`) |
| ✅ **YES** | **`<Space> + yL`** | Normal | `:CopyAbsolutePathWithLine` | **Absolute Path (`:line`)** (e.g. `/path/to/project/file.lua:42`) |
| ✅ **YES** | **`<Space> + yr`** | Normal | `:CopyRelativePath` | **Relative Path** (without line number) |
| ✅ **YES** | **`<Space> + yP`** | Normal | `:CopyAbsolutePath` | **Absolute Path** (without line number) |
| ✅ **YES** | **`<Space> + Y`** | Normal | `copy_absolute_path()` | **Absolute Path** in one key, straight to the OS clipboard `+` (no Yank menu); the fast hand-this-path-to-an-agent move (twin at `<Space> + a`) |
| ✅ **YES** | **`<Space> + yn`** / **`yF`** | Normal | `:CopyFileName` | **File Name** (e.g. `which-key.lua`) |
| ✅ **YES** | **`<Space> + yd`** | Normal | `:CopyFileDirectory` | **File Directory** path with trailing slash (e.g. `/z/repo/`) |
| ✅ **YES** | **`<Space> + ya`** | Normal | `:%y+` | **Copy Whole File** into clipboard register `+` |
| ✅ **YES** | **`<Space> + yb`** | Normal | `copy_branch_name()` | **Branch Name** (e.g. `feat/yank-suite-gems`) |
| ✅ **YES** | **`<Space> + yw`** | Normal | `copy_word_under_cursor()` | **Word Under Cursor** to clipboard |
| ✅ **YES** | **`<Space> + yg`** | Normal / Visual | `:GitLink` | **Copy Git URL** (`gitlinker.nvim`) for current line or visual range |
| ✅ **YES** | **`<Space> + yG`** | Normal / Visual | `:CopyGitUrl` | **Copy Git URL** (`rvim` custom helper with remote, branch, and `#L<line>`) |
| ✅ **YES** | **`<Space> + yh`** | Normal | `copy_commit_hash()` | **Commit Hash** (short, current `HEAD`) |
| ✅ **YES** | **`<Space> + yf`** / **`yp`** | Visual | `yank_*_path_with_line()` | **Relative / Absolute Path with range** (`path#L12-L19`) |
| ✅ **YES** | **`<Space> + yl`** / **`yL`** | Visual | `copy_*_path_with_line()` | **Relative / Absolute Path with range** (`path:12-19`) |

---

### 🧠 3. LSP, Diagnostics & Code Intelligence (`<Space> + c`)

Complete Code Intelligence suite integrated into Which-Key under `<Space> + c`:

| Space? | Keymap | Mode | Action |
| :---: | :--- | :---: | :--- |
| ✅ **YES** | **`<Space> + ca`** | Normal / Visual | **Code Actions** (Quick fixes, refactors) |
| ✅ **YES** | **`<Space> + cf`** | Normal / Visual | **Format Code** with Conform (Prettier / Ktlint / Clang / Stylua) |
| — | **`:ToggleFormatter`** | Command | Toggle `disable_autoformat` for active buffer (no-op since format-on-save was removed) |
| ✅ **YES** | **`<Space> + cr`** | Normal | **Rename symbol** across whole project (*LSP Rename*) |
| ✅ **YES** | **`<Space> + cR`** | Normal | Rename file on disk and update imports automatically |
| ✅ **YES** | **`<Space> + cm`** | Normal | **Markdown Live Preview** in web browser without external server (`:MDPreview`) |
| ✅ **YES** | **`<Space> + cM`** | Normal | **Toggle Markdown Render** in active buffer (`:RenderMarkdown toggle`) |
| ✅ **YES** | **`<Space> + ce`** | Normal / Visual | **Execute Code** buffer or visual selection (`:Runner`) |
| ✅ **YES** | **`<Space> + cD`** | Normal | **Set Root Directory** to detected Git root (`:RootDir`) |
| ✅ **YES** | **`<Space> + cc`** | Normal | **Highlight Colors** toggle in buffer (`:HighlightColors toggle`, nvim-highlight-colors) |
| ✅ **YES** | **`<Space> + cL`** | Normal | Run CodeLens under cursor |
| ✅ **YES** | **`<Space> + cF`** | Normal | **Fix Tabs** (`:retab`) |
| ✅ **YES** | **`<Space> + cs`** | Normal | **Source File** (`:source %`) |
| ✅ **YES** | **`<Space> + cC`** | Normal | Refresh CodeLens in buffer |
| ✅ **YES** | **`<Space> + cd`** | Normal | Show line diagnostics floating window |
| ✅ **YES** | **`<Space> + ci`** | Normal | Toggle LSP inlay hints |
| ✅ **YES** | **`<Space> + cl`** | Normal | **Clean Empty Lines** (`:g/^\s*$/d`) |
| ✅ **YES** | **`<Space> + cI`** | Normal | Show active LSP servers information |
| ✅ **YES** | **`<Space> + cS`** | Visual | **Sort Desc** selection (`:sort!`) |
| ✅ **YES** | **`<Space> + ci`** | Visual | **Sort Case Insensitive** selection (`:sort i`) |
| ✅ **YES** | **`<Space> + cs`** | Visual | **Sort Asc** selection (`:sort`) |
| ✅ **YES** | **`<Space> + cu`** | Visual | **Unique** selection through the `uniq` filter |
| ✅ **YES** | **`<Space> + cx`** | Visual | **Execute Lua** on the selection range (`:'<,'>lua`) |
| ❌ **NO** | **`gd`** | Normal | **Goto definition** under cursor (`Snacks.picker.lsp_definitions`) |
| ❌ **NO** | **`gD`** | Normal | Goto declaration |
| ❌ **NO** | **`gy`** | Normal | Goto type definition |
| ❌ **NO** | **`gr`** | Normal | Find all references |
| ❌ **NO** | **`gI`** | Normal | Goto source definition / implementation |
| ❌ **NO** | **`K`** | Normal | Display hover documentation |
| ❌ **NO** | **`gK`** | Normal | Display signature help |
| ❌ **NO** | **`<Ctrl> + k`** | Insert | Show function arguments popup while typing |
| ❌ **NO** | **`<Ctrl> + j`** | Normal | Jump to next error or diagnostic in buffer |
| ❌ **NO** | **`;s`** / **`<Space> + ;s`** | Normal | **Document Symbols** picker (functions, classes, methods) |
| ❌ **NO** | **`;o`** / **`<Space> + ;o`** | Normal | **Recent files** picker |
| ❌ **NO** | **`;e`** / **`<Space> + ;e`** | Normal | List all diagnostics across project |
| ❌ **NO** | **`;c`** / **`<Space> + ;c`** | Normal | List incoming calls to function under cursor |
| ❌ **NO** | **`]]`** / **`[[`** | Normal | Jump to next / previous reference of symbol under cursor |

#### 🔬 LSP Suite (`<Space> + l`)

Fast LSP and diagnostics shortcuts, parallel to the `c` suite. `la`, `lh`, `lj`, `lr` and `lw` duplicate `ca`, `ci`, `<Ctrl> + j`, `cr` and `UW` on purpose (same convenience pattern as the Toggle suite); `lk` has no other previous-diagnostic binding, and `lc` formats with Conform like every other formatter in rvim. The picker entries (`ld`, `lD`, `lf`, `li`, `lI`, `ll`, `lL`, `ls`, `lS`, `lt`) open the matching `Snacks.picker` source directly.

| Space? | Keymap | Mode | Action |
| :---: | :--- | :---: | :--- |
| ✅ **YES** | **`<Space> + la`** | Normal / Visual | **Code Actions** (same as `ca`) |
| ✅ **YES** | **`<Space> + lc`** | Normal / Visual | **Format Code** with Conform (same as `cf` / `f`) |
| ✅ **YES** | **`<Space> + lg`** | Normal | **Hover Documentation** (same as `K`) |
| ✅ **YES** | **`<Space> + lh`** | Normal | Toggle LSP inlay hints (same as `ci` / `UH`) |
| ✅ **YES** | **`<Space> + lj`** | Normal | Jump to next diagnostic (same as `<Ctrl> + j`) |
| ✅ **YES** | **`<Space> + lk`** | Normal | Jump to previous diagnostic |
| ✅ **YES** | **`<Space> + lr`** | Normal / Visual | **Rename symbol** (same as `cr`) |
| ✅ **YES** | **`<Space> + lw`** | Normal | Toggle word references (same as `UW`) |
| ✅ **YES** | **`<Space> + ld`** | Normal | **Definitions** picker (`Snacks.picker.lsp_definitions`) |
| ✅ **YES** | **`<Space> + lD`** | Normal | **Declarations** picker (`lsp_declarations`) |
| ✅ **YES** | **`<Space> + lf`** | Normal | **References** picker (`lsp_references`) |
| ✅ **YES** | **`<Space> + li`** | Normal | **Implementations** picker (`lsp_implementations`) |
| ✅ **YES** | **`<Space> + lI`** | Normal | **LSP Info**: active servers configuration (`lsp_config`, same as `cl`) |
| ✅ **YES** | **`<Space> + ll`** | Normal | **Buffer Diagnostics** picker (`diagnostics_buffer`) |
| ✅ **YES** | **`<Space> + lL`** | Normal | **Diagnostics** across workspace (`diagnostics`, same as `;e`) |
| ✅ **YES** | **`<Space> + ls`** | Normal | **Document Symbols** picker (`lsp_symbols`, same as `;s`) |
| ✅ **YES** | **`<Space> + lS`** | Normal | **Workspace Symbols** picker (`lsp_workspace_symbols`) |
| ✅ **YES** | **`<Space> + lt`** | Normal | **Type Definitions** picker (`lsp_type_definitions`) |

---

### 🌿 4. Git & Version Control (`which-key` `<Space> + g`)

Pressing `<Space> + g` opens an interactive centered popup menu powered by `which-key.nvim`:

| Space? | Keymap | Mode | Action |
| :---: | :--- | :---: | :--- |
| ✅ **YES** | **`<Space> + ga`** | Normal / Visual | **Stage Hunk** (`Gitsigns`) |
| ✅ **YES** | **`<Space> + gA`** | Normal | **Stage Buffer** (`Gitsigns`) |
| ✅ **YES** | **`<Space> + gb`** | Normal | **Blame** (`Gitsigns`, full commit message) |
| ✅ **YES** | **`<Space> + gB`** | Normal | **Blame buffer** (`Gitsigns`) |
| ✅ **YES** | **`<Space> + gc`** | Normal | **Commit Staged** in floating terminal |
| ✅ **YES** | **`<Space> + gC`** | Normal | **Co-Authors** picker (`co-author.nvim` + `Snacks.picker`) |
| ✅ **YES** | **`<Space> + gd`** | Normal | **Git Diff** (`Gitsigns diffthis HEAD`) |
| ✅ **YES** | **`<Space> + gD`** | Normal | **Toggle MiniDiff overlay** (`mini.diff`) |
| ✅ **YES** | **`<Space> + gf`** | Normal | **File Commits** history picker (`Snacks.picker`) |
| ✅ **YES** | **`<Space> + gg`** | Normal | **Launch Lazygit** |
| ✅ **YES** | **`<Space> + gh`** | Normal | **GitHub Submenu** (see below) |
| ✅ **YES** | **`<Space> + gH`** | Normal | **Toggle stage hunk** (`Gitsigns`) |
| ✅ **YES** | **`<Space> + gi`** | Normal | **Hunk Info** / preview floating window |
| ✅ **YES** | **`<Space> + gI`** | Normal | **Detailed Blame** (`Snacks.git.blame_line`) |
| ✅ **YES** | **`<Space> + gj`** | Normal | Jump to **Next Hunk** |
| ✅ **YES** | **`<Space> + gk`** | Normal | Jump to **Prev Hunk** |
| ✅ **YES** | **`<Space> + gl`** | Normal | **Line Commits** history picker (`Snacks.picker`) |
| ✅ **YES** | **`<Space> + gL`** | Normal | **Git Commit Log** repository history (`Snacks.picker`) |
| ✅ **YES** | **`<Space> + gm`** | Normal | **Git Status** modified/staged files picker (`Snacks.picker`) |
| ✅ **YES** | **`<Space> + go`** | Normal | **Octohub Submenu** (see section 11) |
| ✅ **YES** | **`<Space> + gO`** | Normal | **Open file from blamed commit** in a new tab (`Gitsigns`) |
| ✅ **YES** | **`<Space> + gp`** | Normal | **Toggle stage buffer** (`Gitsigns`) |
| ✅ **YES** | **`<Space> + gP`** | Normal | **Git Pull** fast-forward only in the repository of the current buffer (open buffers reload automatically) |
| ✅ **YES** | **`<Space> + gr`** | Normal / Visual | **Reset Hunk** (`Gitsigns`) |
| ✅ **YES** | **`<Space> + gR`** | Normal | **Reset Buffer** (`Gitsigns`) |
| ✅ **YES** | **`<Space> + gs`** | Normal | **Git Branches** picker & checkout (`Snacks.picker`) |
| ✅ **YES** | **`<Space> + gS`** | Normal | **Git Stash** picker (`Snacks.picker`) |
| ✅ **YES** | **`<Space> + gu`** | Normal / Visual | **Undo Stage Hunk** (`Gitsigns`) |
| ✅ **YES** | **`<Space> + gv`** | Normal | **Select Hunk** visual range (`Gitsigns`) |
| ✅ **YES** | **`<Space> + gw`** | Normal | **Git Browse** repository / file on web (`Snacks.gitbrowse`) |
| ❌ **NO** | **`;m`** | Normal | Direct shortcut to modified files picker (`git_status`) |
| ❌ **NO** | **`;g`** | Normal | Direct shortcut to launch Lazygit |
| ❌ **NO** | **`;h`** | Normal | Direct shortcut to interactive Git hunks picker |
| ❌ **NO** | **`]c`** / **`[c`** | Normal | Jump to next / previous git diff hunk in file |
| ✅ **YES** | **`]e`** / **`[e`** | Normal | Jump to next / previous git hunk (`Gitsigns` `next_hunk`/`prev_hunk`, respetando diff mode) |

#### 🌐 GitHub Submenu (`<Space> + gh`)
| Keymap | Action |
| :--- | :--- |
| **`<Space> + ghi`** | GitHub Issues (open) fuzzy picker |
| **`<Space> + ghI`** | GitHub Issues (all) fuzzy picker |
| **`<Space> + ghp`** | GitHub Pull Requests (open) fuzzy picker |
| **`<Space> + ghP`** | GitHub Pull Requests (all) fuzzy picker |

#### 🎚️ Git Toggles Submenu (`<Space> + gt`)
| Keymap | Action |
| :--- | :--- |
| **`<Space> + gtb`** | Toggle virtual line blame |
| **`<Space> + gtd`** | Toggle deleted lines view |
| **`<Space> + gtl`** | Toggle line highlight |
| **`<Space> + gtn`** | Toggle number highlight |
| **`<Space> + gts`** | Toggle signs in signcolumn |
| **`<Space> + gtw`** | Toggle word diff |

---

###  4.1 Diff Suite (`<Space> + d`)

Full two-pane code comparison and commit history explorer powered by `codediff.nvim`:

| Space? | Keymap | Mode | User Command | Description |
| :---: | :--- | :---: | :--- | :--- |
| ✅ **YES** | **`<Space> + dv`** | Normal | `:CodeDiff` | **Toggle CodeDiff** interactive two-pane diff viewer |
| ✅ **YES** | **`<Space> + dh`** | Normal | `:CodeDiff history %` | **File History** Git commit revisions for current file |
| ✅ **YES** | **`<Space> + dH`** | Normal | `:CodeDiff history` | **Repo History** Git commit revisions across repository |

---

#### 🗒️ Tareas & Issues Suite (`<Space> + T`)

Banded layout: `a` cycles, `b`-`f` is the task band, `m`-`q` is the issue band (creation, backlog, progress, done in alphabetical order inside each band). Task notes (`TAREA-NNN.md`) live under `~/z/vaults/rf-tareas/<repo>/`, one folder per repository; issue notes (`ISSUE-NNN.md`) live under `~/z/vaults/rf-issues/<home-repo>/`, one folder per home-repo picked from the `HR-*` directories of `/z-home-repos` (overrides: `vim.g.rvim_tasks_dir`, `vim.g.rvim_issues_dir`, `vim.g.rvim_home_repos_dir`, and `vim.g.rvim_repos_dir` for the repos root `/z-home-repos/repos`). Both share the same states on the first line `Estado:` (default `backlog`), a `Repo:` line naming the owner folder, and the `Ta` cycle works on either kind. Each list shows one state across every owner; the popup icons color-code the commands: green for the four `New` entries, blue for the backlog lists, yellow for the in-progress lists, grey for the done lists, purple for the cycle. Every save under either root auto-commits and pushes one private notes vault: the common parent `~/z/vaults`, git-inited on the first save with a whitelist `.gitignore` tracking only `rf-tareas/` and `rf-issues/`, and the remote `https://github.com/robert-flo/rf-notes.git` auto-added (override with `vim.g.rvim_notes_remote`).

| Keymap | Action | Description |
| :--- | :--- | :--- |
| **`<Space> + Ta`** | **Cycle Statuses** | `backlog` → `in-progress` → `done`; legacy `idea`/`plan`/`hecha`/`no` migrate one step |
| **`<Space> + Tb`** | **Tareas: NEW - Current Repo** | New task note for the buffer's repository |
| **`<Space> + Tc`** | **Tareas: NEW - Choose Repo** | Pick the repo from `/z-home-repos/repos`, creates the task note there |
| **`<Space> + Td`** | **Tareas: En el Backlog (all)** | Backlog tasks across every repo |
| **`<Space> + Te`** | **Tareas: En Progreso (all)** | In-progress tasks across every repo |
| **`<Space> + Tf`** | **Tareas: Done (all)** | Done tasks across every repo |
| **`<Space> + Tm`** | **Issues: NEW - Current Home-Repo** | New issue note in the home-repo the buffer lives in; asks which one if there is no context |
| **`<Space> + Tn`** | **Issues: NEW - Choose Home-Repo** | Pick a home-repo (`HR-*`), creates the issue note there |
| **`<Space> + To`** | **Issues: En el Backlog (all)** | Backlog issues across every home-repo |
| **`<Space> + Tp`** | **Issues: En Progreso (all)** | In-progress issues across every home-repo |
| **`<Space> + Tq`** | **Issues: Done (all)** | Done issues across every home-repo |

---

### 🏠 5. Startup Dashboard (`Snacks.dashboard`)

When launched with an empty buffer (`rvim`), an advanced multi-pane interactive dashboard opens with direct one-key actions, dynamic time-of-day greeting, live weather telemetry, an ANSI color swatch, Solarized Osaka theme synchronization, and GitHub CLI integration:

- **The 98% Space Rule (`width` & `row`)**: Dynamically computes pane width (`math.floor((cols * 0.98 - gap) / 2)`) to take full advantage of wide displays (up to 98% of terminal width) and sets top row margin (`row = 2`) for maximum vertical space utilization. Automatically recalculates on `VimResized`.
- **Self-Contained Color Swatch (`rvim-dashboard-colors`)**: Renders a 3-row Solarized ANSI bar with no external dependency; uses `colorscript -e square` instead when that command is installed.
- **High-Contrast Clean Notifications (`rvim-dashboard-notify`)**: Integrates an isolated sanitizer (`bin/rvim-dashboard-notify`) that strips terminal OSC background queries and cursor position requests while mapping illegible dark gray ANSI escape codes to crisp, high-contrast Solarized base1 (`#93a1a1`) and base3 (`#fdf6e3`).
- **Visual Polishing & Cursor Hiding**: Hides the blinking block cursor on dashboard entry (`cursor_blend = 100`) and removes trailing empty-line tildes (`eob: " "`), automatically restoring them on buffer leave (`cursor_blend = 0`).
- **Dynamic Greeting & Telemetry**: Time-aware greeting banner (`󰖙 Buenos días` / `󰖚 Buenas tardes` / `󰖝 Buenas noches, <user> • <fecha>`) coupled with live weather telemetry (`󰖐 San Salvador: ...`) cached asynchronously with a 1-hour TTL.
- **Solarized Osaka Theme Sync**: Custom highlights for `SnacksDashboardHeader` (Cyan), `SnacksDashboardTitle` (Violet), `SnacksDashboardKey` (Orange), `SnacksDashboardIcon` (Blue), `SnacksDashboardDesc` (Base fg), and `SnacksDashboardSpecial` (Solarized Green).

#### Pane 1 (Left): Navigation, Editing & Maintenance Hub
| Key | Action | Description |
| :---: | :--- | :--- |
| **`f`** | **Find files** (`;f`) | Fuzzy search repository files & directories with Oil float |
| **`e`** | **New file** | Open clean buffer and enter insert mode (`:ene \| startinsert`) |
| **`r`** | **Live Grep** (`;r`) | Search project text with ripgrep (`Snacks.picker.grep`) |
| **`o`** | **Recent files** (`;o`) | Fuzzy search recently edited files (`Snacks.picker.oldfiles`) |
| **`t`** | **File Manager** (`;t`) | Open integrated Elio terminal file manager (`:lua require('tfm').open()`) |
| **`b`** | **Buffers** (`;b`) | Fuzzy search open buffers (`Snacks.picker.buffers`) |
| **`g`** | **Open Lazygit** (`;g`) | Launch integrated floating Lazygit terminal |
| **`d`** | **Code Diff** | Open 2-way / 3-way visual code diff split (`:CodeDiff`) |
| **`m`** | **Mason Tools** | Open Mason package installer for LSP, linters, and formatters (`:Mason`) |
| **`c`** | **Config** | Browse Neovim configuration files (`~/.config/rvim`) |
| **`z`** | **Force Quit** | Discard all changes and exit immediately (`:q!`) |
| **`q`** | **Quit** | Cleanly exit Neovim (`:qa`) |

#### Pane 2 (Right): Live Telemetry, Universal GitHub CLI & Workspace Status
| Key | Action | Description |
| :---: | :--- | :--- |
| — | **Color Script** | Vibrant 3-line terminal square palette without exit artifacts |
| — | **Live Weather** | Compact single-line weather telemetry (`wttr.in`) |
| **`n`** | **Notifications** | View sanitized, readable GitHub notifications with web jump (`:lua vim.ui.open(...)`) |
| **`B`** | **Browse Repo** | Open repository directly on GitHub (`Snacks.gitbrowse()`) *(Git only)* |
| **`i`** | **Open Issues** | Universal priority issues: repo issues (in git) or assigned GitHub issues (outside git) |
| **`P`** | **Open PRs** | Universal priority PRs: repo PRs (in git) or authored GitHub PRs (outside git) |
| — | **Git Status & Workspace** | Working tree diff or clean branch commits (in git) / system status (outside git) |
| — | **Recent Files** | Instant list of 8 recently opened files |
| — | **Projects** | Instant list of 6 recent project workspaces |

---

### 🎨 5.1 Theme Refinements (`rvim.theme.highlights`)

Ported from nvim2k's `plugin/after/highlights.lua` and re-applied on **every** colorscheme load (startup, `<Space> + QT` cycle, colorscheme picker previews) through a `ColorScheme` autocmd (`lua/rvim/config/autocmds.lua` -> `lua/rvim/theme/highlights.lua`):

- **Dark themes (Solarized Osaka, Onedark)**: full nvim2k block, verbatim. Backgrounds cleared to `none` on `Normal`, `NormalFloat`, `FloatBorder`, `Pmenu`, `Terminal`, `EndOfBuffer`, `FoldColumn`, `Folded`, `SignColumn`; fixed colors for `Search` (`#8BCD5B`), `CurSearch` (`#EFBD5D`), `IncSearch` (`#F15664`), `CursorLine`/`CursorColumn` (`#1A1A1F`) and `Visual` (`#103070`).
- **Blade Runner**: dark theme with opaque background (`transparent = false`, `#141A28` for Ghostty bloom shader compatibility), `rainbow_brackets`, `sql_strings`, and `terminal_colors` enabled; keeps its native palette untouched.
- **Clavis Light**: untouched. Without changing the terminal (niri) background, clearing backgrounds in light mode would put light text over the terminal's dark background, so the light theme keeps its own opaque values.

---

### ✨ 5.2 Snacks UX Upgrades (dim, indent, notifier, prompt, layouts)

| Feature | Behavior |
| :--- | :--- |
| **`Snacks.dim`** | Dims code outside the current Treesitter scope (5-20 lines, siblings included). Toggle with `UB` |
| **`Snacks.indent`** | Rainbow indent guides: 8 colors (`SnacksIndent1..8`) with the `▍` separator character |
| **`Snacks.notifier`** | Compact style: 2s timeout, width 40/0.4, sorted by level then age, per-level icons, `HH:MM` timestamps |
| **Prompt in title** | `Snacks.input` and `Snacks.picker` render the prompt as the window title with a left icon and auto-expand to content |
| **Per-source layouts** | `files/buffers/git_files/git_status/recent/smart`: horizontal with 60% preview; `zoxide` 70%, `projects` 80%; `commands/command_history/notifications/search_history/icons`: compact palette; `help/man`: `ivy_split`; `git_branches`: vertical; `undo`: ivy |
| **`Snacks.scope`** | Textobjects `ii` (inner Treesitter scope) / `ai` (full scope) and jumps `[a` / `]a` to the top/bottom scope edge |
| **`Snacks.zen`** | Zen mode (`UZ` / `zw`) hides statusline & tabline and dims with the dim toggle; zoom (`zW` / `sZ`) without backdrop and full width |
| **`Snacks.terminal`** | Floating terminal module enabled with rounded border (90% float style); dedicated keymap suite pending placement |
| **`Snacks.util.blend` guard** | Blend wrapper + dynamic `SnacksPickerDimmed` so dimming never crashes on transparent themes (DiffAdd nil-fg) |

---

### 🔍 6. Inside Pickers (`Snacks.picker`)

| Keymap | Action |
| :--- | :--- |
| **`<Esc>`** or **`q`** | Close picker (`<Esc>` also closes from insert mode) |
| **`<Enter>`** | Open selected file / item |
| **`<Ctrl> + n`** / **`<Ctrl> + p`** | Navigate down / up in results |
| **`<Ctrl> + u`** / **`<Ctrl> + d`** | Scroll preview pane up / down |
| **`<Ctrl> + s`** | Open selected file in horizontal split |
| **`<Ctrl> + v`** | Open selected file in vertical split |
| **`<Ctrl> + t`** | Open selected file in new tab |
| **`<Tab>`** | Select / deselect multiple items |
| **`<Ctrl> + q`** | Send selected items to quickfix list |

---

### 📂 7. Inside File Explorer (`Oil.nvim` with `sf`)

| Keymap | Action |
| :--- | :--- |
| **`<Enter>`** | Open file or enter directory |
| **`h`** | Go to parent directory |
| **`q`** | Close file explorer |
| **`:w`** | Save changes (rename, move, or delete files directly as buffer text) |

---

### 🤖 8. GitHub Copilot & Autocomplete (`blink.cmp`)

| Space? | Keymap | Mode | Action |
| :---: | :--- | :---: | :--- |
| ✅ **YES** | **`<Ctrl> + g`** | Insert | Manually trigger the autocomplete menu: show, show documentation or hide it (`blink.cmp`) |
| ❌ **NO** | **`<Ctrl> + Space`** | Insert | Auto-trigger of the autocomplete menu, disabled in the blink.cmp keymap | 
| ❌ **NO** | **`<Enter>`** or **`<Ctrl> + y`** | Insert | Accept autocomplete popup suggestion (`blink.cmp`) |
| ❌ **NO** | **`<Ctrl> + l`** | Insert | Accept full Copilot ghost text suggestion |
| ❌ **NO** | **`<Alt> + l`** | Insert | Accept next word from Copilot suggestion |
| ❌ **NO** | **`<Alt> + Shift + l`** | Insert | Accept next line from Copilot suggestion |
| ❌ **NO** | **`<Alt> + ]`** / **`<Alt> + [`** | Insert | Cycle to next / previous Copilot suggestion |
| ❌ **NO** | **`<Ctrl> + ]`** | Insert | Dismiss Copilot suggestion |

---

### 🪟 9. Windows, Tabs & Buffers

Comprehensive window management, split controls, tabs, and buffer operations with full Which-Key integration:

#### 󰈔 Buffers Suite (`<Space> + b`)
| Keymap | Direct Shortcut | Action | Description |
| :--- | :---: | :--- | :--- |
| **`<Space> + bb`** | **`\\`** / **`;b`** | **List Buffers** | Fuzzy search open buffers and switch |
| **`<Space> + bd`** | — | **Delete Hidden Buffers** | Close all unlisted/hidden buffers with unsaved-change protection |
| **`<Space> + bx`** | — | **Close Current Buffer** | Close active buffer (`:bdelete`) |
| **`<Space> + bo`** | — | **Close Other Buffers** | Close all buffers except current (`:%bd\|e#\|bd#`) |

#### 🔎 Refactor Suite (`<Space> + r`)
| Keymap | Direct Shortcut | Action | Description |
| :--- | :---: | :--- | :--- |
| **`<Space> + ra`** | — | **Project Search & Replace** | Interactive project-wide find and replace (`:Replace`) |
| **`<Space> + rw`** | — | **Replace Word Everywhere** | Open project replace prefilled with word under cursor (`:Replace <cword>`) |
| **`<Space> + rb`** | — | **Replace Buffer** | Start confirmed search and replace within buffer (`:%s///gc`) |
| **`<Space> + rs`** | — | **Replace Word Buffer** | Replace word under cursor across buffer (`:%s/\<cword\>/<cword>/gI`) |
| **`<Space> + rc`** | — | **Replace Word Buffer (Confirm)** | Replace word under cursor across buffer, confirming each match (`:%s/\<cword\>/<cword>/gcI`) |
| **`<Space> + rv`** *(Visual)* | — | **Replace Selection in Buffer** | Yank visual selection and start confirmed replace with it as literal pattern (`:%s/\V<cword>//gc`) |

#### 📦 Packages Suite (`<Space> + p`)
| Keymap | Direct Shortcut | Action | Description |
| :--- | :---: | :--- | :--- |
| **`<Space> + pm`** | — | **Mason** | Open Mason tool manager UI (`:Mason`) |
| **`<Space> + pmt`** | — | **Mason Tools Update** | Install missing / update Mason tools (`:MasonToolsUpdate`) |
| **`<Space> + pe`** | — | **Profiler Scratch** | Record/stop profiler samples on a scratch buffer (`Snacks.profiler.scratch()`) |
| **`<Space> + pf`** | — | **Profiler Pick** | Pick recorded profiler samples (`Snacks.profiler.pick()`) |
| **`<Space> + pt`** | — | **Profiler Toggle** | Toggle Snacks profiler recording (`Snacks.profiler.toggle()`) |
| **`<Space> + pu`** | — | **Update Plugins** | Update all plugins via the built-in manager (`vim.pack.update()`) |
| **`<Space> + py`** *(Normal / Visual)* | — | **Paste Last Yank** | Paste from register `0`, immune to deletions with `d` or `x` (`"0p`) |
| **`<Space> + pY`** | — | **Paste Before** | Paste before cursor from register `0` (`"0P`) |

####  Split / Window Suite (`<Space> + s`)
| Keymap | Direct Shortcut | Action | Description |
| :--- | :---: | :--- | :--- |
| **`<Space> + s/`** | **`ss`** | **Horizontal Split** | Split window horizontally (`:split`) |
| **`<Space> + sv`** | **`sv`** | **Vertical Split** | Split window vertically (`:vsplit`) |
| **`<Space> + sa`** | — | **Vertical Split** | Split window vertically (`:vsplit`, nvim2k-style duplicate of `sv`) |
| **`<Space> + ss`** | — | **AutoTile Split** | Dynamically split window horizontally/vertically by aspect ratio (`:AutoTile`, nvim2k-style) |
| **`<Space> + se`** | — | **Equalize Splits** | Equalize all split dimensions (`<C-w>=`) |
| **`<Space> + sx`** | — | **Close Split** | Close current split window (`:close`) |
| **`<Space> + sh`** | **`sh`** | **Focus Left** | Move focus to left split (`<C-w>h`) |
| **`<Space> + sj`** | **`sj`** | **Focus Down** | Move focus to lower split (`<C-w>j`) |
| **`<Space> + sk`** | **`sk`** | **Focus Up** | Move focus to upper split (`<C-w>k`) |
| **`<Space> + sl`** | **`sl`** | **Focus Right** | Move focus to right split (`<C-w>l`) |
| **`<Space> + so`** | — | **Close Others** | Close all other split windows (`<C-w>o`) |
| **`<Space> + sH`** | — | **Decrease Width** | Shrink current split by 10 columns (`:vertical resize -10`) |
| **`<Space> + sL`** | — | **Increase Width** | Grow current split by 10 columns (`:vertical resize +10`) |
| **`<Space> + sJ`** | — | **Decrease Height** | Shrink current split by 5 lines (`:resize -5`) |
| **`<Space> + sK`** | — | **Increase Height** | Grow current split by 5 lines (`:resize +5`) |
| **`<Space> + sT`** | — | **Split to Tab** | Move current split to its own tab (`<C-w>T`) |
| **`<Space> + sZ`** | — | **Zoom Split** | Toggle maximize of current split (`Snacks.zen.zoom()`, duplicate of `zW`/`UZ`) |
| **`<Space> + s\``** | — | **Previous Window** | Jump to previously used window (`<C-w>p`) |

#### 󰓩 Tabs Suite (`<Space> + t`)
| Keymap | Direct Shortcut | Action | Description |
| :--- | :---: | :--- | :--- |
| **`<Space> + te`** | **`te`** | **New Tab** | Open a new clean tab (`:tabedit`) |
| **`<Space> + tx`** | — | **Close Tab** | Close active tab (`:tabclose`) |
| **`<Space> + tl`** | **`<Tab>`** | **Next Tab** | Switch to next tab (`:tabnext`) |
| **`<Space> + th`** | **`<S-Tab>`** | **Previous Tab** | Switch to previous tab (`:tabprev`) |
| **`<Space> + td`** | — | **Duplicate Buffer** | Open current buffer in a new tab (`:tab split`) |
| **`<Space> + to`** | — | **Close Others** | Close all other tabs (`:tabonly`) |
| **`<Space> + tH`** | — | **Move Tab Left** | Reorder tab one position left (`:-tabmove`) |
| **`<Space> + tL`** | — | **Move Tab Right** | Reorder tab one position right (`:+tabmove`) |
| **`<Space> + tp`** | — | **Tab Picker** | Browse all tabs (with their buffers) and jump (`pick_tabs()`) |

#### 💻 Terminal Suite (`<Space> + h`)
| Keymap | Direct Shortcut | Action | Description |
| :--- | :---: | :--- | :--- |
| **`<Space> + h\``** | — | **Horizontal Terminal** | Toggle a horizontal terminal (`:Sterm`) |
| **`<Space> + hc`** | — | **Rails Console** | Rails console in a horizontal terminal (`:Sterm bundle exec rails console`) |
| **`<Space> + hd`** | — | **Exe Launcher** | Run `dexe` in a horizontal terminal (`:Sterm dexe`) |
| **`<Space> + hf`** | — | **Full / Current Terminal** | Toggle a terminal in the current window (`:Tterm`) |
| **`<Space> + hn`** | — | **Node** | Node REPL in a horizontal terminal (`:Sterm node`) |
| **`<Space> + hp`** | — | **Python** | Python REPL in a horizontal terminal (`:Sterm python`) |
| **`<Space> + hr`** | — | **Ruby** | Ruby REPL in a horizontal terminal (`:Sterm irb`) |
| **`<Space> + hs`** | — | **Horizontal Terminal** | Same as `h\`` (`:Sterm`) |
| **`<Space> + ht`** | — | **Floating Terminal** | Toggle a floating terminal (`:Fterm`) |
| **`<Space> + hv`** | — | **Vertical Terminal** | Toggle a vertical terminal (`:Vterm`) |

####  Writing Suite (`<Space> + z`)
| Keymap | Direct Shortcut | Action | Description |
| :--- | :---: | :--- | :--- |
| **`<Space> + zc`** | — | **Spellcheck** | Toggle spellchecking (`Snacks.toggle.option("spell")`) |
| **`<Space> + zd`** | — | **Dim** | Toggle dimmed inactive code (`Snacks.toggle.dim`) |
| **`<Space> + zf`** | — | **Force Write (sudo)** | Write the file with elevated permissions (`:w !sudo tee % >/dev/null`) |
| **`<Space> + zj`** | **`]s`** | **Next Misspell** | Jump to the next misspelled word (`]s`) |
| **`<Space> + zk`** | **`[s`** | **Previous Misspell** | Jump to the previous misspelled word (`[s`) |
| **`<Space> + zn`** | — | **Write Without Formatting** | Write the buffer with the formatter skipped (`disable_autoformat`); same as `:w` since format-on-save is off |
| **`<Space> + zw`** | — | **Zen** | Toggle zen (distraction-free) mode |
| **`<Space> + zW`** | — | **Zoom** | Toggle zoom of the current window (`Snacks.zen.zoom`) |

####  Restarts
| Keymap | Direct Shortcut | Action | Description |
| :--- | :---: | :--- | :--- |
| **`<Space> + ;x`** | **`ZR`** | **Reload / Restart** | Restart Neovim and restore windows, tabs, and buffers (`:restart`) |
| **`<Space> + ;X`** | — | **Force Restart** | Discard unsaved changes in all buffers and restart Neovim (`:restart +qall!`) |

#### Toggle Suite (`<Space> + U`)
| Keymap | Direct Shortcut | Action | Description |
| :--- | :---: | :--- | :--- |
| **`<Space> + UB`** | — | **Dim** | Toggle dimmed inactive code (`Snacks.toggle.dim`) |
| **`<Space> + UD`** | — | **Diagnostics** | Toggle LSP diagnostics display |
| **`<Space> + UH`** | — | **Inlay Hints** | Toggle inlay hints (duplicated from `<Space> + ci` for convenience) |
| **`<Space> + UL`** | — | **Line Numbers** | Toggle absolute & relative line numbers |
| **`<Space> + UN`** | — | **Line Wrap** | Toggle line wrapping (`wrap`) |
| **`<Space> + UR`** | — | **Relative Numbers** | Toggle relative line numbers (`relativenumber`) |
| **`<Space> + US`** | — | **Spellcheck** | Toggle spellchecking (duplicated from `<Space> + zc`) |
| **`<Space> + UW`** | — | **Word References** | Toggle LSP word reference highlighting |
| **`<Space> + UZ`** | — | **Zen** | Toggle zen mode (duplicated from `<Space> + zw`) |

---
#### 🧩 Q Pickers Suite (`<Space> + Q`)

Snacks pickers for Neovim's own state. Force quit now lives at `<Space> + q` (moved from `<Space> + za`).

| Keymap | Direct Shortcut | Action | Description |
| :--- | :---: | :--- | :--- |
| **`<Space> + Qa`** | — | **Autocmds** | Fuzzy search all autocmds (`Snacks.picker.autocmds`) |
| **`<Space> + Qc`** | — | **Command History** | Fuzzy search command history (`Snacks.picker.command_history`) |
| **`<Space> + QC`** | — | **Colorschemes** | Preview and switch colorschemes live (`Snacks.picker.colorschemes`) |
| **`<Space> + Qd`** | — | **Docs** | Search Neovim help tags (`Snacks.picker.help`) |
| **`<Space> + Qg`** | — | **Commands** | Browse all Ex commands (`Snacks.picker.commands`) |
| **`<Space> + Qh`** | — | **Highlights** | Browse and preview highlight groups (`Snacks.picker.highlights`) |
| **`<Space> + Qj`** | — | **Jump List** | Browse the jump list (`Snacks.picker.jumps`) |
| **`<Space> + Qk`** | — | **Keymaps** | Browse all keymaps (`Snacks.picker.keymaps`) |
| **`<Space> + Qm`** | — | **Marks** | Browse marks (`Snacks.picker.marks`) |
| **`<Space> + QM`** | — | **Man Pages** | Search man pages (`Snacks.picker.man`) |
| **`<Space> + Qn`** | — | **Notifications** | Browse notification history (`Snacks.picker.notifications`) |
| **`<Space> + Qs`** | — | **Search History** | Fuzzy search search history (`Snacks.picker.search_history`) |
| **`<Space> + Qt`** | — | **Treesitter Find** | Treesitter symbol search (`Snacks.picker.treesitter`) |
| **`<Space> + Qf`** | — | **Change Filetype** | Pick a filetype for the active buffer (`vim.ui.select` over all filetypes) |
| **`<Space> + Qi`** | — | **Inspect Position** | Inspect syntax, treesitter and extmarks under the cursor (`vim.show_pos`) |

---

#### 🗂️ Vaults Suite (`<Space> + v`)

Obsidian vault workflows without leaving Neovim. The suite scans the vault root (`/z/vaults/`) at runtime, so new vaults appear in the pickers automatically. Obsidian internals (`.obsidian/`, `.trash/`, `.smart-env/`) are excluded from every picker. Daybook notes are created as `<daybook>/<YYYY-MM-DD>.md` (path and format configurable via `M.cfg` in `lua/rvim/utils/vaults.lua`).

| Keymap | Direct Shortcut | Action | Description |
| :--- | :---: | :--- | :--- |
| **`<Space> + vv`** | — | **Open Vault** | Pick a vault, then browse its files (`Snacks.picker.files`) |
| **`<Space> + vf`** | — | **All Vault Files** | File search across every vault |
| **`<Space> + vg`** | — | **Grep Vaults** | Live grep across every vault |
| **`<Space> + vt`** | — | **Incomplete Todos** | Picker over `- [ ]` items in all vaults |
| **`<Space> + vc`** | — | **Create Note** | Pick a vault and path, creates folders and the file |
| **`<Space> + vx`** | — | **Toggle Todo** | Toggles the `- [ ]` / `- [x]` todo on the current line |
| **`<Space> + vX`** | — | **Mark All Todos Done** | Marks every `- [ ]` in the current buffer as `- [x]` |
| **`<Space> + vE`** | — | **Elio in Vaults** | Open elio directly at the vaults root (`/z/vaults`) |
| **`<Space> + v]`** | — | **Next Incomplete Todo** | Jump to the next `- [ ]` in the buffer |
| **`<Space> + v[`** | — | **Previous Incomplete Todo** | Jump to the previous `- [ ]` in the buffer |
| **`<Space> + vs`** | — | **Commit Note** | `git add` + commit of the current note inside its vault |
| **`<Space> + vn`** | — | **Today's Note** | Open or create today's note in the daybook vault |
| **`<Space> + vh`** | — | **Yesterday's Note** | Daybook note shifted one day back |
| **`<Space> + vl`** | — | **Tomorrow's Note** | Daybook note shifted one day forward |
| **`<Space> + vd1-9`** | — | **Daybook +Days** | Daybook note N days later (1-9) |
| **`<Space> + vD1-9`** | — | **Daybook -Days** | Daybook note N days ago (1-9) |
| **`<Space> + vw1-9`** | — | **Daybook +Weeks** | Daybook note N weeks later (1-9) |
| **`<Space> + vW1-9`** | — | **Daybook -Weeks** | Daybook note N weeks ago (1-9) |
| **`<Space> + vm1-9`** | — | **Daybook +Months** | Daybook note N months later (1-9) |
| **`<Space> + vM1-9`** | — | **Daybook -Months** | Daybook note N months ago (1-9) |
| **`<Space> + vy1-9`** | — | **Daybook +Years** | Daybook note N years later (1-9) |
| **`<Space> + vY1-9`** | — | **Daybook -Years** | Daybook note N years ago (1-9) |

---


#### 󰉋 Explorer & Files Suite (`<Space> + e`)
| Keymap | Direct Shortcut | Action | Description |
| :--- | :---: | :--- | :--- |
| **`<Space> + ee`** | **`sf`** | **File Explorer** | Open Oil floating file explorer with preview |
| **`<Space> + ea`** | — | **Alternate File** | Jump to the alternate buffer (`:b#`) |
| **`<Space> + ec`** | — | **Edit Configs** | Configs submenu, see below |
| **`<Space> + et`** / **`el`** | **`;t`** | **TFM (Elio)** | Launch integrated full-width Elio terminal file manager (`:Tfm`) |
| **`<Space> + es`** | — | **Elio Split** | Open Elio in a horizontal split (`:TfmSplit`) |
| **`<Space> + ev`** | — | **Elio Vsplit** | Open Elio in a vertical split (`:TfmVsplit`) |
| **`<Space> + eT`** | — | **Elio Tab** | Open Elio in a new tab (`:TfmTabedit`) |
| **`<Space> + e.`** | — | **Elio Last Dir** | Reopen Elio in the last directory it opened in |
| **`<Space> + eR`** | — | **Elio /z-home-repos** | Open Elio directly in the repos root (`/z-home-repos`) |
| **`<Space> + em`** | — | **Readme** | Open `README.md` in the current repo |
| **`<Space> + eM`** | **`;M`** | **Repo Markdown** | Search all `.md` and `.markdown` files anchored to repo root |
| **`<Space> + ez`** | **`;z`** | **Drive /z/** | Search all files and directories across `/z/` with Oil integration |
| **`<Space> + eh`** | **`;H`** | **Home ~/** | Search all files and directories across `$HOME` with Oil integration |
| **`<Space> + er`** | — | **Ranger Picker** | Open floating Ranger file manager (`:RangerPicker`) |
| **`<Space> + ep`** | — | **Package.json** | Open project `package.json` in centered 80% floating modal |
| **`<Space> + en`** | — | **New File** | Open a new empty buffer (`:enew`) |

#### ⚙️ Edit Configs Submenu (`<Space> + ec`)

| Keymap | Action |
| :--- | :--- |
| **`<Space> + ecc`** | Neovim Configs: pickme file picker over your Neovim config dir (`stdpath("config")`) |
| **`<Space> + eccL`** | Neovim Logs: pickme file picker over `stdpath("state")` |
| **`<Space> + eccP`** | Neovim Plugins: pickme file picker over `stdpath("data")/site/pack` (vim.pack plugins) |
| **`<Space> + ecf`** | Fish Config: `~/.config/fish/config.fish` |
| **`<Space> + ecg`** | Git Config: `~/.config/git/config` |
| **`<Space> + eck`** | Ghostty Config: `~/.config/ghostty/config` |
| **`<Space> + ecN`** | Niri Config: `~/.config/niri/config.kdl` |
| **`<Space> + ecn`** | Neovim Init: `$MYVIMRC` |
| **`<Space> + ecp`** | Plugin List: `lua/rvim/plugins/init.lua` |
| **`<Space> + ecr`** | Rvim Keymaps: `lua/rvim/plugins/which-key.lua` |
| **`<Space> + ect`** | Herdr Config: `~/.config/herdr/config.toml` |

---

---

### 󰉋 9.1 Terminal File Manager (`elio` & `tfm.nvim`)

rvim integrates [`tfm.nvim`](https://github.com/rolv-apneseth/tfm.nvim) natively configured with [`elio`](https://elio-fm.github.io) (`/usr/bin/elio`), opening in a full-width, 98% height floating modal:

| Space? | Keymap | User Command | Description |
| :---: | :--- | :--- | :--- |
| ✅ **YES** | **`<Space> + et`** / **`el`** | `:Tfm` | **Open Elio** at current file or directory |
| ✅ **YES** | **`<Space> + es`** | `:TfmSplit` | **Open in Horizontal Split** |
| ✅ **YES** | **`<Space> + ev`** | `:TfmVsplit` | **Open in Vertical Split** |
| ✅ **YES** | **`<Space> + eT`** | `:TfmTabedit` | **Open in New Tab** |
| ✅ **YES** | **`<Space> + et`** / **`<Space> + el`** | `:Tfm` | **TFM (Elio)** from Explorer suite |
| ❌ **NO** | **`;t`** / **`<Space> + ;t`** | `:Tfm` | **Direct Express Shortcut** |

#### In-buffer TFM terminal shortcuts:
- **`<C-v>`**: Force opening selected file in vertical split
- **`<C-x>`**: Force opening selected file in horizontal split
- **`<C-t>`**: Force opening selected file in new tab
- **`<Esc>`**: Exit Elio (`q`)

Integration gems (`lua/rvim/utils/elio.lua`): every elio key routes through the wrapper, so the floating window gets a border title showing the directory you opened it in, the statusline hides while elio is on screen and returns on exit, and the last directory is remembered across sessions (state file `stdpath("state")/rvim_elio_dir`). **`<Space> + e.`** reopens elio there; **`<Space> + vE`** jumps straight to the vaults root. **`<Space> + eR`** opens elio directly in the repos root `/z-home-repos`.

---

####  Insert Suite (`<Space> + i`)

Utility insertions ported from nvim2k's `i` group plus the PickMe pickers and the Nerdy icon browser (which stay off their default keybindings in rvim, so the suite lives entirely in `which-key.lua`).

| Keymap | Direct Shortcut | Action | Description |
| :--- | :---: | :--- | :--- |
| **`<Space> + id`** | — | **Date** | Inserts `## <weekday>, <d Mon, YYYY, hh:mm:ss AM/PM>` below the cursor |
| **`<Space> + if`** | — | **File Name** | Inserts the current file's name (`%:t`) below the cursor |
| **`<Space> + ip`** | — | **Relative Path** | Inserts the buffer path (`%`) below the cursor |
| **`<Space> + iP`** | — | **Absolute Path** | Inserts the full path (`%:p`) below the cursor |
| **`<Space> + it`** | — | **Time** | Inserts `## <hh:mm:ss AM/PM>` below the cursor |
| **`<Space> + ii`** | — | **Icons** | Browse Nerd Font icons and yank the picked glyph (`PickMe`) |
| **`<Space> + in`** | — | **Browse Nerd Icons** | Browse every Nerd Font glyph by name (`nerdy.nvim`) |
| **`<Space> + iN`** | — | **Recent Nerd Icons** | Browse the recently used icons (`nerdy.nvim`) |
| **`<Space> + ir`** | — | **Registers** | Browse and paste from registers (`PickMe`) |
| **`<Space> + is`** | — | **Spell Suggestions** | Spelling suggestions for the word under the cursor (`PickMe`, needs `spell`) |
| **`<Space> + iv`** | — | **Clipboard** | Pick from Wayland clipboard history (`PickMe`, needs `cliphist`) |

#### 🔖 Bookmarks Suite (`<Space> + m`)

Persistent, project-aware line bookmarks backed by SQLite ([heilgar/bookmarks.nvim](https://github.com/heilgar/bookmarks.nvim)): bookmarks anchor to the project root, survive restarts, carry the line's content and timestamp, and can be isolated per Git branch at runtime. Named lists organize bookmarks per project, feature, or workflow. The plugin's pickers are Telescope-based, so rvim ships a minimal dedicated Telescope setup for this suite only, loaded lazily on first use (rvim's own pickers stay on Snacks).

| Keymap | Direct Shortcut | Action | Description |
| :--- | :---: | :--- | :--- |
| **`<Space> + ma`** | — | **Add Bookmark** | Add a bookmark on the current line (sign column + line highlight) |
| **`<Space> + md`** | — | **Delete Bookmark** | Remove the bookmark on the current line |
| **`<Space> + ml`** | — | **List Bookmarks** | Telescope picker over the active list's bookmarks, fuzzy search + async preview |
| **`<Space> + mj`** | — | **Next Bookmark** | Jump to the next bookmark in the file |
| **`<Space> + mk`** | — | **Previous Bookmark** | Jump to the previous bookmark in the file |
| **`<Space> + ms`** | — | **Switch List** | Telescope picker to switch, create (`<C-n>`), rename (`<C-r>`) or delete (`<C-d>`) lists |
| **`<Space> + mL`** | — | **Show Lists** | Show all bookmark lists, the active one marked |
| **`<Space> + mB`** | — | **Toggle Branch Scope** | Switch between project-wide and branch-specific bookmarks |

Storage lives in `stdpath("data")/rvim_bookmarks.db`. Plugin default keymaps are disabled (`default_mappings = false`); every binding is rvim-owned, and Neovim's native marks (`ma`, `'a`) remain untouched.

### 📱 10. Language Support & Toolchains

rvim provides an out-of-the-box development environment for modern Android applications, native systems programming, and scripting:

| Ecosystem / Language | Filetypes | Treesitter Parser | Language Server (LSP) | Formatter / Linter |
| :--- | :--- | :--- | :--- | :--- |
| **Android Kotlin** | `.kt`, `.kts` | `kotlin` | `kotlin_language_server` | `ktlint` |
| **Android Java** | `.java` | `java` | `jdtls` | `google-java-format` / `clang-format` |
| **Android Layouts / XML** | `AndroidManifest.xml`, `res/**/*.xml`, `.xml` | `xml` | `lemminx` | `xmlformatter` / `prettier` |
| **Gradle Build System** | `build.gradle`, `settings.gradle`, `*.properties` | `groovy`, `kotlin`, `properties` | — | `npm-groovy-lint` |
| **Android NDK / C / C++** | `.c`, `.cpp`, `.cc`, `.h`, `.hpp`, `CMakeLists.txt` | `c`, `cpp`, `cmake` | `clangd` (with background indexing) | `clang-format` |
| **Qt / QML** | `.qml` | `qmljs` | `qmlls` | Native / LSP |
| **Shell Scripting** | `.sh`, `gradlew` | `bash` | `bashls` | `shellcheck`, `shfmt` |
| **Python** | `.py` | `python` | `pyright` | `black` / `ruff` |
| **Web & TypeScript** | `.ts`, `.tsx`, `.js`, `.jsx`, `.json` | `typescript`, `tsx`, `javascript`, `json` | `vtsls`, `eslint` | `oxfmt` / `prettierd` / `prettier` |
| **Styling & Markup** | `.css`, `.scss`, `.html`, `.md`, `.mdx` | `css`, `scss`, `html`, `markdown` | `cssls`, `tailwindcss` | `oxfmt` / `prettier` |
| **Systems & Config** | `.rs`, `.lua`, `.toml`, `.yaml` | `rust`, `lua`, `toml`, `yaml` | `rust_analyzer`, `lua_ls` | `stylua` |

---

### 🐙 11. GitHub & Repositories (`Octohub.nvim`)

rvim integrates [`octohub.nvim`](https://github.com/2kabhishek/octohub.nvim) alongside [`utils.nvim`](https://github.com/2kabhishek/utils.nvim) and [`pickme.nvim`](https://github.com/2kabhishek/pickme.nvim), delegating UI picker queries directly to `Snacks.picker`:

> 🔑 **Requirement**: Requires the GitHub CLI tool (`gh`) authenticated with `gh auth login`.

| Space? | Keymap | Action |
| :---: | :--- | :--- |
| ✅ **YES** | **`<Space> + goo`** | **Browse & clone all repositories** in interactive fuzzy picker |
| ✅ **YES** | **`<Space> + gos`** | Repositories sorted by **stars** |
| ✅ **YES** | **`<Space> + gou`** | Repositories sorted by **last updated** |
| ✅ **YES** | **`<Space> + goU`** | Repositories sorted by **last pushed** |
| ✅ **YES** | **`<Space> + goc`** | Repositories sorted by **creation date** |
| ✅ **YES** | **`<Space> + gof`** | Repositories sorted by **forks** |
| ✅ **YES** | **`<Space> + goi`** | Repositories sorted by **open issues** |
| ✅ **YES** | **`<Space> + gol`** | Repositories sorted by **language** |
| ✅ **YES** | **`<Space> + gob`** | Repositories sorted by **size** |
| ✅ **YES** | **`<Space> + goA`** | Show only **archived** repositories |
| ✅ **YES** | **`<Space> + goF`** | Show only **forked** repositories |
| ✅ **YES** | **`<Space> + goP`** | Show only **private** repositories |
| ✅ **YES** | **`<Space> + goS`** | Show only **starred** repositories |
| ✅ **YES** | **`<Space> + goT`** | Show only **template** repositories |
| ✅ **YES** | **`<Space> + goL`** | Interactive **language filter picker** |
| ✅ **YES** | **`<Space> + gog`** | View **GitHub contribution graph** popup |
| ✅ **YES** | **`<Space> + goa`** | View **recent GitHub activity** |
| ✅ **YES** | **`<Space> + gor`** | View **current repository statistics** |
| ✅ **YES** | **`<Space> + got`** | View **complete profile & repository stats** |
| ✅ **YES** | **`<Space> + gow`** | Open current repository on GitHub in web browser |
| ✅ **YES** | **`<Space> + gop`** | Open authenticated user's profile in web browser |

---

### 🛠️ 12. Seeker & Homegrown Plugins Suite

rvim integrates [`seeker.nvim`](https://github.com/2kabhishek/seeker.nvim) and [`homegrown.nvim`](https://github.com/2kabhishek/homegrown.nvim) to provide seamless search transitions and high-performance native editor extensions without external daemon dependencies:

#### 🔍 Seeker: Bidirectional File & Grep Bridge
- **Instant Search Mode Switching**: When searching files in `:Seeker files` or `:Seeker git_files`, press `<Ctrl> + e` to immediately transition to ripgrep scoped exclusively to the matched files (`toggle_to_grep`). Press `<Ctrl> + e` again in grep mode to jump back to the file list (`toggle_to_file`).
- **Exclude Filter**: Press `<Ctrl> + x` to toggle excluding highlighted files from the search set.

| Keymap | Shortcut | Action | Description |
| :--- | :---: | :--- | :--- |
| **`<Space> + ;a`** | **`;a`** | **Seeker Files** | File search with instant `<C-e>` toggle to ripgrep |
| **`<Space> + ;F`** | **`;F`** | **Seeker Git Files** | Git-tracked file search with Seeker mode toggling |
| **`<Space> + ;G`** | **`;G`** | **Seeker Grep** | Live grep search with instant `<C-e>` toggle back to file list |
| **`<Space> + ;W`** | **`;W`** | **Seeker Grep Word** | Grep word under cursor or visual selection |

#### 🌿 Homegrown: Lightweight Editor Utilities
- **`:MDPreview` (`<Space> + cm`)**: Browser-based real-time markdown preview without Node.js or external servers. Automatically creates a standalone bundle in `/tmp/nvim_md/` and live-syncs on `TextChanged` and `TextChangedI`.
- **`:Runner` (`<Space> + ce`)**: Asynchronous code execution for active buffer or visual selection (`lua`, `vim`, `python`, `node`, `ts-node`, `bash`, `go`, `ruby`, `elixir`, `java`).
- **`:AutoTile` (`<Space> + sa`)**: Smart autotiling split that evaluates the active window's aspect ratio (`width >= height * 2.0` $\to$ vertical split, otherwise horizontal split).
- **`:Replace` (`<Space> + ra`)**: Project-wide search and replace using Ripgrep and Quickfix with interactive confirmation modes (`cfdo %s/.../.../g | update`).
- **`:RootDir` (`<Space> + cD`)**: Automatically changes the current buffer window directory (`lcd`) to the Git repository root.
- **`:RangerPicker` (`<Space> + er`)**: Opens the Ranger file manager in a centered floating window powered by `Snacks.terminal`.
- **Conflict & Line Motions**:
  - **`[x` / `]x`**: Instantly jump to the previous / next Git merge conflict marker (`<<<<<<<`, `=======`, `>>>>>>>`).
  - **`[<space>` / `]<space>`**: Insert blank line above / below cursor without moving the cursor.

---

### 🎨 13. Markdown Rendering & Notes Suite (`render-markdown.nvim`)

rvim integrates [`render-markdown.nvim`](https://github.com/MeanderingProgrammer/render-markdown.nvim) to transform raw Markdown source code into formatted, beautifully rendered documents inside Neovim buffers and picker previews:

#### ⚡ Highlights & Rendering Capabilities
- **Picker Preview Integration**: Works seamlessly with `Snacks.picker.files` (`<Space>em` / `;M`). Preview windows automatically disable line numbers (`number = false`), enable line wrapping (`wrap = true`), and enforce concealment (`conceallevel = 2`) so markdown notes preview like rendered pages rather than raw source code.
- **Obsidian & GitHub Callouts**: Renders all standard callout blocks (`> [!NOTE]`, `> [!TIP]`, `> [!WARNING]`, `> [!IMPORTANT]`, `> [!CAUTION]`, `> [!BUG]`, `> [!EXAMPLE]`, `> [!QUOTE]`) into styled, colored alert boxes with icons.
- **Header Badges**: Hides raw `#` characters and displays styled heading level icons (`󰲡`, `󰲣`, `󰲥`, `󰲧`, `󰲩`, `󰲫`) with colored accent banners.
- **Unicode Tables**: Formats pipe tables with clean Unicode box-drawing borders (`┌─┬─┐`, `│ │ │`, `└─┴─┘`).
- **Interactive Checkboxes**: Converts `- [ ]` and `- [x]` into visual checkbox icons (`󰄱`, `󰄲`).
- **Clean Bullets & Code Blocks**: Renders multi-level bullet points (`●`, `○`, `◆`) and shaded code block containers.

| Keymap | Mode | Action | Description |
| :--- | :---: | :--- | :--- |
| **`<Space> + cM`** | Normal | **Toggle Markdown Render** | Toggle between rendered and raw markdown in active buffer (`:RenderMarkdown toggle`) |
| **`<Space> + cm`** | Normal | **Markdown Live Preview** | Open live-sync preview in web browser (`:MDPreview`) |



