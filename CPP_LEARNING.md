# Neovim C++ learning setup

Your Neovim config lives in `~/dotfiles/nvim/.config/nvim/`. `~/.config/nvim` links to it on macOS. `init.lua` loads options, keymaps, autocommands, and lazy.nvim plugins. The config also supports Java, Kotlin, Lua, Git navigation, and general editing.

## What C++ uses

- Treesitter highlights C++ syntax.
- `blink.cmp` provides completion. `clangd` supplies C++ symbols, diagnostics, definitions, references, and inline hints.
- On macOS, clangd starts through `xcrun`. On Linux it starts from `PATH`.
- `conform.nvim` uses `clang-format` for C++ formatting on save and with `Space l f`.
- `Space r r` saves, compiles a single C++17 file with warnings, and runs it in a Neovim terminal split. `Space r c` checks it and opens compiler errors in quickfix.
- `Space l h` switches source and header when clangd is attached. `gd`, `gr`, and `K` navigate definitions, references, and documentation.

## macOS commands

```sh
xcode-select --install
brew install git neovim stow cmake clang-format
xcrun clangd --version
clang++ --version
```

## Fedora Linux commands

```sh
sudo dnf install git stow neovim clang clang-tools-extra cmake
clangd --version
clang-format --version
clang++ --version
```

For other distributions, install packages that provide `nvim`, `clang++`, `clangd`, `clang-format`, and `cmake`. Package names vary.

## Link the shared Neovim config on Linux

From `~/dotfiles`, inspect any existing `~/.config/nvim` before linking. Then run:

```sh
cd ~/dotfiles
stow --simulate --verbose --target="$HOME" nvim
stow --verbose --target="$HOME" nvim
nvim --version
```

Run `nvim` once with internet access so lazy.nvim can install plugins. Check `:LspInfo` in a C++ file and `:ConformInfo` for the formatter.

## First exercise

```sh
mkdir -p ~/cpp-exercises/hello
cd ~/cpp-exercises/hello
printf '%s\n' '-std=c++17' '-Wall' '-Wextra' '-Wpedantic' > compile_flags.txt
nvim main.cpp
```

Write a `main` function, then press `Space r r` to run it. Use `Space r c` to inspect compiler errors. `compile_flags.txt` gives clangd the same basic language settings as the run shortcut. For larger projects, generate `compile_commands.json` with CMake and use the project's build command. The run shortcut compiles one source file only.

## Relevant config files

- `lua/config/autocmds.lua` defines the C++ run and check shortcuts.
- `lua/plugins/coding.lua` configures clangd, completion, and formatting.
- `lua/plugins/editor.lua` configures Treesitter and navigation.
- `lua/config/keymaps.lua` holds general shortcuts.
