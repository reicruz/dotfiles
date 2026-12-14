---
name: dev-setup
description: Set up Rei's portable macOS iTerm2, zsh, VS Code and local Board environment from the dotfiles checkout. Use for an explicit development environment setup request.
disable-model-invocation: true
---

Locate the dotfiles checkout three directories above this skill's directory (`${CLAUDE_SKILL_DIR}`). Keep the user's working repository as the project. Read the checkout README and setup.sh. Only run the installer from the dotfiles checkout.

If --preview is present, perform read-only prerequisite checks, describe changes and stop before any install, download, application launch or write.

1. Check macOS, git, node, npm, claude, Homebrew, iTerm.app and Visual Studio Code.app. Report Docker and GitHub CLI readiness separately. Use the supplied Node environment. If iTerm2 or VS Code is missing and Homebrew is available, install only the missing apps with brew install --cask iterm2 or visual-studio-code. If device management blocks an app, report the fallback and continue available setup. Leave authentication to the user.
2. Run bash setup.sh --apply from the checkout. Never read credentials, change identity or write into the working repository.
3. Verify the Dev profile JSON, its shell command, zsh syntax, all four fonts, and compare ~/.config/dev-shell/code --list-extensions with extensions.txt. Report missing items accurately. Open iTerm2 and tell the user to select Profiles > Dev. Open the working project with ~/.config/dev-shell/code and the project path unless the working directory is the dotfiles checkout.
4. Check the local Board using npx --yes @vercel/board@0.80.0 --url http://127.0.0.1:4100/api/board whoami. If the port is free and Board is down, start npx --yes @vercel/board@0.80.0 serve --no-open --dir "$(mktemp -d)" as a background process and verify again. If unavailable, use native Explore mode. Report the inspector URL and how to invoke /swarm orient. Leave project startup and investigation for the user.

Arguments: $ARGUMENTS
