#!/usr/bin/env bash


# set alias:
#  alias 5. 'bash $HOME/.bin/git-identity-switch/gis.sh'

IDENTITY_FILE="$HOME/.config/git-identity-switch/pro.files"

select_identity() {
  local profile
  if [ ! -d .git ]; then 
    echo "This folder does not contains a repository";
    else 
      profile=$(cat $IDENTITY_FILE | fzf --prompt="Select GIT profile")
      [[ -z "$profile" ]] && echo " No selection made" && exit 1
      git config --local user.name "$(echo $profile | cut -d "|" -f 1)" --replace-all
      git config --local user.email "$(echo $profile | cut -d "|" -f 2)" --replace-all
  fi
}

main () {
select_identity
}


main





