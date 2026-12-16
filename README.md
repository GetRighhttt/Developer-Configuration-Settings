# Developer Configuration Settings

The Ghostty setup, shared language environment, and separate Neovim practice profile are described in [PRACTICE.md](PRACTICE.md). Ghostty has its own configuration; WezTerm remains available.

My development environment, kept in version control so I can rebuild a familiar terminal and editor setup without relying on memory. The original macOS Stow packages remain at the repository root, and Fedora Linux additions live under `linux/fedora/`.

This repository is intentionally personal rather than a universal bootstrap script. It reflects how I work today—primarily Android and Kotlin development—with a fast terminal workflow, a keyboard-focused Neovim setup, and a consistent Catppuccin-inspired interface.

## What is included

| Package | Configuration | Purpose |
| --- | --- | --- |
| `ghostty` | `.config/ghostty/config` | Independent Ghostty appearance and pane shortcuts |
| `practice` | `.config/nvim-practice/`, `.local/bin/` | Minimal Neovim profile and single-file language runners |
| `zsh` | `.zshrc`, `.config/zsh/development.zsh` | Oh My Zsh, Android/JDK environment variables, development paths, and Starship initialization |
| `starship` | `.config/starship/starship.toml` | Prompt symbols and language/tool indicators |
| `wezterm` | `.config/wezterm/wezterm.lua` | Terminal appearance, tabs, panes, links, and keyboard shortcuts |
| `nvim` | `.config/nvim/` | Lua-based Neovim configuration with LSP, completion, formatting, navigation, and Git tooling |
| `vim` | `.vimrc` | A minimal fallback Vim configuration |

The macOS directory structure follows the [GNU Stow](https://www.gnu.org/software/stow/) package convention. Each top-level package mirrors the path it should have beneath the home directory. Fedora-specific additions are separate Stow packages under `linux/fedora/`, so they do not replace or change the existing root-level configuration paths.

## Highlights

- A shared Catppuccin Mocha look across WezTerm and Neovim
- A shell environment prepared for Android SDK tools, JDK 17, Homebrew, and the VS Code command-line launcher
- Kotlin, Java, C, C++, and Lua language support in Neovim through Mason and the built-in LSP client
- Code navigation for learning how a codebase fits together: call and type hierarchies, a symbol outline, and a sticky header showing the current class and function
- Completion with `blink.cmp`, formatting with `conform.nvim`, and syntax-aware editing with Treesitter
- Fast project navigation with Telescope and Oil
- Git change indicators and hunk actions with Gitsigns
- Reproducible Neovim plugin versions through `lazy-lock.json`

## Prerequisites

The root-level configuration is designed for macOS and expects the following tools:

- [Homebrew](https://brew.sh/)
- [Git](https://git-scm.com/)
- [GNU Stow](https://www.gnu.org/software/stow/)
- [Oh My Zsh](https://ohmyz.sh/)
- [Starship](https://starship.rs/)
- [WezTerm](https://wezterm.org/)
- [Neovim](https://neovim.io/)
- JetBrains Mono and Symbols Nerd Font Mono, or compatible fonts
- JDK 17 and the Android SDK when using the Android-specific shell settings

The core command-line tools can be installed with Homebrew:

```sh
brew install git neovim starship stow
brew install --cask wezterm
```

The Zsh configuration also enables these Oh My Zsh plugins:

- [`zsh-autosuggestions`](https://github.com/zsh-users/zsh-autosuggestions)
- [`zsh-syntax-highlighting`](https://github.com/zsh-users/zsh-syntax-highlighting)

Install them in the Oh My Zsh custom plugins directory before loading this `.zshrc`.

### Fedora Linux

Fedora Linux additions are provided in `linux/fedora/`. The current Fedora package contains Linux-friendly Zsh and WezTerm configurations. The original macOS configurations remain in the root-level `zsh/` and `wezterm/` packages.

Install the command-line tools with DNF:

```sh
sudo dnf install git stow zsh neovim starship
```

Install WezTerm using its [official Linux installation instructions](https://wezterm.org/install/linux.html). For the Fedora RPM package, follow the Fedora/Copr instructions there. Install compatible JetBrains Mono and Symbols Nerd Font Mono fonts if you want the configured typography.

From the repository root, preview and then install the Fedora Zsh and WezTerm packages:

```sh
stow --simulate --verbose --dir=linux/fedora --target="$HOME" zsh wezterm
stow --verbose --dir=linux/fedora --target="$HOME" zsh wezterm
```

The Fedora Zsh config tolerates missing optional tools and Oh My Zsh plugins. To use Zsh for the current terminal, run `zsh`; to make it the login shell, run `chsh -s "$(command -v zsh)"` and sign out and back in. The Fedora WezTerm config uses Ctrl-based shortcuts and leaves renderer selection to WezTerm.

## Installation

Clone the repository into the home directory:

```sh
git clone https://github.com/GetRighhttt/Developer-Configuration-Settings.git ~/dotfiles
cd ~/dotfiles
```

Before creating links, back up any existing configuration files that you want to keep. Then preview the changes Stow would make:

```sh
stow --simulate --verbose zsh vim nvim starship wezterm ghostty practice
```

If the preview looks correct, create the links:

```sh
stow --verbose zsh vim nvim starship wezterm ghostty practice
```

Restart the shell or reload its configuration:

```sh
exec zsh
```

On its first launch, Neovim bootstraps `lazy.nvim`. Mason then installs the configured language servers and formatting tools, so the initial setup requires an internet connection.

> [!CAUTION]
> Stow stops when a destination conflicts with a real file. Resolve those files deliberately instead of using `stow --adopt` without reviewing the result; `--adopt` can replace tracked repository content with the existing destination files.

## Machine-specific settings

The shared language environment is in `zsh/.config/zsh/development.zsh`. It discovers Homebrew and the Android SDK on macOS, selects JDK 17 for production tools, and uses the installed Python 3.14. `DETEKT_JAVA_HOME` defaults to the selected JDK 17 unless a valid separate path is already configured. Linux uses its own JDK selection. See [PRACTICE.md](PRACTICE.md) for the Ghostty and practice workflow.

`.zprofile` remains local to the Mac and is not part of this repository. Install the shell plugins before using the full root-level Zsh setup on another machine. The separate `linux/fedora/` packages remain available.

## Neovim workflow

The leader key is `Space`.

| Shortcut | Action |
| --- | --- |
| `Space f f` | Find files |
| `Space f g` | Search project text |
| `Space f b` | Browse open buffers |
| `Space f h` | Search help tags |
| `Space f r` | Open recent files |
| `Space /` | Search within the current buffer |
| `Space e` or `-` | Open the Oil file explorer |
| `Space l f` | Format the current buffer |
| `Space l r` | Rename the symbol under the cursor |
| `Space l a` | Show available code actions |
| `g d` / `g r` | Go to the definition / list the references of the symbol under the cursor |
| `g I` / `g y` | Go to the implementation / type definition |
| `Space l c i` | List the callers of the function under the cursor |
| `Space l c o` | List the functions the function under the cursor calls |
| `Space l t s` / `Space l t b` | Show the parent / child types of the class under the cursor |
| `Space l o` | Toggle the outline of classes and functions in the current file |
| `Space l s` / `Space l S` | Search symbols in the current file / the whole project |
| `Space l h` | Switch between a C/C++ source file and its header |
| `Space l H` | Toggle inline type and parameter hints |
| `Space w` | Save the current buffer |
| `Space x` | Close the current buffer |
| `Ctrl h/j/k/l` | Move between editor windows |
| `]c` / `[c` | Move between Git changes |
| `Space g p` | Preview the current Git hunk |
| `Space g b` | Show a line's Git blame information |

Language servers:

- Kotlin uses JetBrains' `kotlin-lsp`, which ships its own Java runtime.
- Java uses `jdtls`, which needs JDK 25 or newer to run (`brew install --cask corretto@25`). Neovim starts it with that JDK, so the shell's `JAVA_HOME` and Gradle builds keep using JDK 17.
- C and C++ use Xcode's `clangd` on macOS so the SDK headers resolve. Projects need a `compile_commands.json` or `compile_flags.txt` for accurate results.

C++ and Lua format on save. Kotlin, Java and C use manual formatting. Use `:FormatDisable!` for the current buffer or `:FormatDisable` globally. `:FormatEnable` restores formatting.

### Single-file C++ exercises

Install Xcode command line tools and run `brew install clang-format cmake`. Open `nvim main.cpp` and write a program with a `main` function.

- `Space r r` saves, compiles with clang++ in C++17 mode and runs in a terminal split. Type input directly. After the program exits, press Enter to close the split.
- `Space r c` saves and checks syntax and warnings. Press Enter on a quickfix entry to jump to its line. Close the list with `:cclose`.
- Both shortcuts use `-Wall -Wextra -Wpedantic`. The executable lives in Neovim’s temporary directory. For multi-file projects use the project build system instead.

## WezTerm workflow

| Shortcut | Action |
| --- | --- |
| `Command T` | Open a tab |
| `Command W` | Close the active pane |
| `Command D` | Split the pane horizontally |
| `Command Shift D` | Split the pane vertically |
| `Ctrl Shift H/J/K/L` | Move between panes |
| `Command +` / `Command -` | Increase or decrease font size |
| `Command 0` | Reset font size |
| `Command Shift P` | Open the command palette |
| `Ctrl Shift Space` | Open Quick Select |
| `Command Shift F` | Search scrollback history |
| `Command-click` | Open a detected link |

## Updating

Pull repository changes and ask Stow to refresh the links. On macOS, use the root-level packages; on Fedora, use the Linux packages shown above:

```sh
cd ~/dotfiles
git pull --ff-only
stow --restow zsh vim nvim starship wezterm ghostty practice
```

Inside Neovim, run `:Lazy sync` to update plugins and refresh `lazy-lock.json` when you intentionally want to move to newer plugin versions.

To remove the managed links without deleting this repository:

```sh
cd ~/dotfiles
stow --delete zsh vim nvim starship wezterm ghostty practice
```

## Repository hygiene

Keep credentials and machine secrets out of this repository. API keys, signing files, SSH keys, local environment files, and private tokens should be stored in an appropriate secret manager or an ignored local file.

When changing shared configuration, test it in a new terminal session before closing the current working session. That leaves a known-good shell available if a startup file contains an error.
