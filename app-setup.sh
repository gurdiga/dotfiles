#!/bin/bash

echo "Installing applications..."

# See https://sipb.mit.edu/doc/safe-shell/
set -euf -o pipefail

grep -F '.bash_aliases' ~/.bashrc || \
	echo '. ~/.bash_aliases' >> ~/.bashrc

grep -F '.bashrc.my' ~/.bashrc || \
	echo '. ~/.bashrc.my' >> ~/.bashrc

grep -F '~/.bashrc' ~/.bash_profile || \
	echo '. ~/.bashrc' >> ~/.bash_profile

DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

ln -v -s "$DIR"/{.gitconfig,.gitignore,.vimrc,.bash_aliases,.bashrc.my,vimp,.mplayer,.screenrc,.irbrc,.ctags,.my.cnf} ~/
# -f -n so re-running is idempotent: without -n, ln follows the existing
# symlink and creates skills/skills inside the repo itself.
mkdir -p ~/.claude ~/.agents
ln -v -sfn "$DIR"/.claude/skills ~/.claude/skills
ln -v -sfn "$DIR"/.claude/rules ~/.claude/rules
ln -v -sfn "$DIR"/.claude/agents ~/.claude/agents
ln -v -sfn "$DIR"/.agents/skills ~/.agents/skills
mkdir -p ~/.codex
# Preserve existing instructions unless this is already the intended link.
if [ ! ~/.codex/AGENTS.md -ef "$DIR"/codex/AGENTS.md ]; then
	ln -v -s "$DIR"/codex/AGENTS.md ~/.codex/AGENTS.md
fi
# No -f here: this file holds live settings, so fail loudly rather than
# clobber the one on a machine that already has it.
ln -v -s "$DIR"/.claude/settings.json ~/.claude/settings.json

crontab < .crontab

brew install git
brew install make curl wget htop unrar watch vim imagemagick rsync gifsicle asciinema mpv ffmpeg pgrep mtr tree jq ctags moreutils sqlite-utils shellcheck terminal-notifier
brew install coreutils grep gnu-sed findutils
brew install fd ag fzf && /usr/local/opt/fzf/install

brew install bash bash-completion

BREW_BASH=$(brew --prefix)/bin/bash
sudo sh -c "echo $BREW_BASH >> /etc/shells"
chsh -s $BREW_BASH

# for the `www` alias
brew install nginx
git clone git@github.com:suzanshakya/nginx-server.git ~/src/nginx-server

curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.35.1/install.sh | bash

function check_fzf_patch() {
	source ~/.bashrc # load fzf that was installed above
	local file=`source_location __fzf_history__ | awk '{print \$3}'`

	if [ -z file ]; then
		cat <<-EOF

		__fzf_history__ function is not defined in the current shell; will not patch.

		EOF
	elif grep -F '# gurdiga@gmail.com: uniq history' $file; then
		cat <<-EOF

		fzf is already patched. It’s all good.

		EOF
	else
		cat <<-EOF
		++ Here is the file to patch: $file. Insert this line as appropriate:

			tac | awk -F '^ *[0-9]+  ' '!x[\$2]++' | tac | # gurdiga@gmail.com: uniq history

		EOF
	fi
}

check_fzf_patch
