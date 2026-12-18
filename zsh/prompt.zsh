autoload colors && colors

if (( $+commands[git] ))
then
  git="$commands[git]"
else
  git="/usr/bin/git"
fi

check_docker() {
  if [ -f /.dockerenv ]; then
      echo "(docker)";
  fi
}

git_prompt() {
  local git_status line branch ahead dirty
  git_status=$($git status --porcelain=v2 --branch 2>/dev/null) || return

  for line in ${(f)git_status}; do
    case $line in
      '# branch.head '*) branch=${line#\# branch.head } ;;
      '# branch.ab +'*) ahead=${${line#\# branch.ab +}%% *} ;;
      '#'*) ;;
      *) dirty='*'; break ;;
    esac
  done

  [[ $branch == '(detached)' ]] && return
  [[ $ahead == 0 ]] && ahead=''

  echo "%{$fg[cyan]%}@$branch${ahead:+[$ahead]}$dirty%{$reset_color%}"
}

directory_name() {
  if [[ $(pwd) == $HOME ]]; then
    echo "%{$fg_bold[yellow]%}~%{$reset_color%}"
  else
    echo "%{\e[3m%}%{$fg_bold[yellow]%}%1/%{$reset_color%}"
  fi
}

export PROMPT=$'%{$fg[blue]%}$(check_docker)%{$reset_color%}%{$fg[cyan]%}%n:%{$reset_color%}$(directory_name)$(git_prompt)\$ '
