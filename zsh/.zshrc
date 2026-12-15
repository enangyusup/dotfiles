# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

if [[ ":$FPATH:" != *":/home/enang/.zsh/completions:"* ]]; then export FPATH="/home/enang/.zsh/completions:$FPATH"; fi

export EDITOR='nvim'
export ZSH="$HOME/.oh-my-zsh"

export PATH=$PATH:~/.cargo/bin/
export PATH=$PATH:~/.local/bin/

ZSH_THEME="steeef"
# ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(git virtualenv docker docker-compose)

source $ZSH/oh-my-zsh.sh
export LANG=en_US.UTF-8

#alias
alias vim="nvim"
alias zshconfig="nvim ~/.zshrc"
alias yd-mp4="yt-dlp -S res,ext:mp4:m4a --recode mp4"
alias yd-mp3="yt-dlp -x --audio-format mp3 --embed-thumbnail --add-metadata --audio-quality 128K"
alias activate="[ -f '.venv/bin/activate' ] && source .venv/bin/activate"
alias loadzsh="source ~/.zshrc"

eval "$(/home/enang/.local/bin/mise activate zsh)"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

if [ -f ~/.zshrc_custom ]; then
    source ~/.zshrc_custom
fi
