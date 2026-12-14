# macOS dotfiles

On a Mac with Node, npm and Claude Code, unpack the ZIP into your home directory or clone this repository to `~/dotfiles`. From the project you want to work in, run:

```sh
claude --add-dir ~/dotfiles
```

Enter `/dev-setup` or use `/dev-setup --preview` to check prerequisites first. Open **Profiles → Dev** in iTerm2. Run `devcode .` there to open the isolated VS Code environment. Keep the lead Claude session open for `/swarm orient`, `investigate`, `find`, `perf`, `plan`, `review` and `debrief`.

Try `/swarm perf --agents 3 Investigate dashboard loading as accounts grow`. Workers inspect source and the lead ranks hypotheses with a measurement plan. Omit the count for adaptive sizing or the focus to let Claude pick a user journey.

Run `/swarm debrief` after a change to summarize user impact, decisions, verification gaps and operational risks. Supply a commit range or PR diff to narrow the scope.

## Manual setup

With iTerm2 and VS Code installed, run `bash ~/dotfiles/setup.sh --apply`. The installer downloads pinned Oh My Zsh, Powerlevel10k, zsh-syntax-highlighting and MesloLGS NF, then installs the extensions in extensions.txt at available Marketplace versions. Powerlevel10k fetches gitstatus on first launch. Existing nvm loads if needed. The setup skill also checks local Board and can install missing apps through Homebrew.

The Dev profile uses a separate ZDOTDIR and the captured colors, fonts and terminal settings. Its shell skips your regular startup files. Use your regular terminal for tools that rely on custom shell initialization. VS Code uses separate data and extension directories. Opening the regular app uses its default profile.

## File locations

- `~/.config/dev-shell` holds shell files, tools and isolated editor data. Rerunning setup refreshes the Dev settings.
- `~/Library/Application Support/iTerm2/DynamicProfiles/dev-shell.json` adds the profile.
- `~/Library/Fonts` receives missing MesloLGS NF variants.

To revert, close Dev windows, move the Dev profile JSON and config directory to Trash after saving any work, and remove only fonts you added. Quit any local Board process. The ZIP contains the same files as the Git repository.
