# vim:et sts=2 sw=2 ft=zsh
#
# Requires the `prompt-pwd` and `git-info` zmodules to be included in the .zimrc file.

if (( ! ${+HOMETOWN_CUSTOM} )) typeset -g HOMETOWN_CUSTOM='%*'
if (( ! ${+HOMETOWN_LINEBREAK_BEFORE_PROMPT} )) typeset -gi HOMETOWN_LINEBREAK_BEFORE_PROMPT=1
if (( ! ${+HOMETOWN_LINEBREAK_BEFORE_GIT_REF} )) typeset -gi HOMETOWN_LINEBREAK_BEFORE_GIT_REF=0
if (( ! ${+HOMETOWN_LINEBREAK_AFTER_GIT_REF} )) typeset -gi HOMETOWN_LINEBREAK_AFTER_GIT_REF=1

setopt nopromptbang prompt{cr,percent,sp,subst}

zstyle ':zim:prompt-pwd:git-root' format '%U%d%u'
zstyle ':zim:prompt-pwd:tail' length 2

typeset -gA git_info
if (( ${+functions[git-info]} )); then
  zstyle ':zim:git-info' verbose yes
  zstyle ':zim:git-info:branch' format '%F{140}%b'
  zstyle ':zim:git-info:commit' format '%F{247}%c'
  zstyle ':zim:git-info:ahead' format '%F{216}+%A '
  zstyle ':zim:git-info:behind' format '%F{216}-%B '
  zstyle ':zim:git-info:position' format '%F{86}@%p '
  zstyle ':zim:git-info:stashed' format '%F{81}%S\$ '
  zstyle ':zim:git-info:untracked' format '%F{162}%u'
  zstyle ':zim:git-info:unmerged' format '%F{162}%U'
  zstyle ':zim:git-info:work-deleted' format '%F{162}%X'
  zstyle ':zim:git-info:work-modified' format '%F{162}%M'
  zstyle ':zim:git-info:index-added' format '%F{120}%a'
  zstyle ':zim:git-info:index-deleted' format '%F{120}%x'
  zstyle ':zim:git-info:index-modified' format '%F{120}%m'
  zstyle ':zim:git-info:index-renamed' format '%F{120}%r'
  zstyle ':zim:git-info:action' format ' %F{199}%s'
  zstyle ':zim:git-info:keys' format \
      'prompt' ' ${${HOMETOWN_LINEBREAK_BEFORE_GIT_REF:#0}:+%f
}%b%c %A%B%p${${HOMETOWN_LINEBREAK_AFTER_GIT_REF:#0}:+%f
}%S%F{247}%u?? %F{247}%UUU %F{247}%X_D %F{247}%M_M %F{247}%aA_ %F{247}%xD_ %F{247}%mM_ %F{247}%rR_%s'

  autoload -Uz add-zsh-hook && add-zsh-hook precmd git-info
fi

PS1='${${HOMETOWN_LINEBREAK_BEFORE_PROMPT:#0}:+
}${SSH_TTY:+"%F{109}%n@%m%f "}${HOMETOWN_CUSTOM:+"%F{247}${HOMETOWN_CUSTOM} "}%F{39}$(prompt-pwd)${(e)git_info[prompt]}%f
%F{%(?.76.88)}%#%f '
unset RPS1
