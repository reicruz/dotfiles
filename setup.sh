#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
target=$HOME
case ${1:-} in
  --stage) target=${2:?Provide a temporary directory} ;;
  --apply) ;;
  *) echo "Usage: bash setup.sh --apply or bash setup.sh --stage /path/to/temp"; exit 2 ;;
esac
[[ "$target" = /* && -d "$target" ]] || exit 2
command -v node >/dev/null
base="$target/.config/dev-shell"
profiles="$target/Library/Application Support/iTerm2/DynamicProfiles"
fonts="$target/Library/Fonts"
mkdir -p "$base/vscode/User" "$profiles" "$fonts"
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT

fetch_repo() {
  local repo=$1 rev=$2 dest=$3
  if [[ -f "$dest/.dev-shell-$rev" ]]; then return; fi
  if [[ -e "$dest" ]]; then echo "Check existing directory: $dest" >&2; exit 1; fi
  local tmp
  tmp=$(mktemp -d "$scratch/pkg.XXXXXX")
  curl -fsSL --retry 2 --max-time 60 "https://codeload.github.com/$repo/tar.gz/$rev" |
    tar -xz -C "$tmp" --strip-components=1
  touch "$tmp/.dev-shell-$rev"
  mv "$tmp" "$dest"
}

fetch_repo ohmyzsh/ohmyzsh c87fd60c1f296ba825432342cb9401d072ccff5d "$base/oh-my-zsh"
fetch_repo romkatv/powerlevel10k 00919c410b0b831044202028b0d77caa1a3a2f5a "$base/oh-my-zsh/custom/themes/powerlevel10k"
fetch_repo zsh-users/zsh-syntax-highlighting 0c549153c86faeac6078497c9c34a4abb11da001 "$base/highlighting"
for style in Regular Bold Italic 'Bold Italic'; do
  file="MesloLGS NF $style.ttf"
  if [[ ! -e "$fonts/$file" ]]; then
    curl -fsSL --retry 2 --max-time 45 "https://raw.githubusercontent.com/romkatv/powerlevel10k-media/145eb9fbc2f42ee408dacd9b22d8e6e0e553f83d/${file// /%20}" -o "$scratch/font"
    mv "$scratch/font" "$fonts/$file"
  fi
done
cp .zshrc .p10k.zsh code "$base/"
chmod +x "$base/code"
cp settings.json "$base/vscode/User/settings.json"
node - "$base" "$profiles/dev-shell.json" <<'JS'
const fs = require("node:fs");
const [dir, dest] = process.argv.slice(2);
const config = require("./iterm.json");
const profile = config.Profiles[0];
profile["Custom Command"] = "Yes";
profile.Command = '/usr/bin/env "ZDOTDIR=' + dir + '" /bin/zsh -il';
if (fs.existsSync(dest) && JSON.parse(fs.readFileSync(dest)).Profiles[0].Guid !== profile.Guid)
  throw new Error("Existing iTerm profile at " + dest);
fs.writeFileSync(dest + ".tmp", JSON.stringify(config, null, 2));
fs.renameSync(dest + ".tmp", dest);
JS
echo "Dev profile ready. Choose Profiles > Dev in iTerm2."
if [[ "$1" == --apply ]]; then
  args=()
  while IFS= read -r ext; do args+=(--install-extension "$ext"); done < extensions.txt
  "$base/code" "${args[@]}"
  echo "Open a project with devcode . in the Dev shell."
fi
