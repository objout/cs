#!/bin/bash

remotes=(
"gitee-objout git@gitee.com:objout/cs.git"
"github-objout git@objout.github.com:objout/cs.git"
"codeberg-objout git@objout.codeberg.org:objout/cs.git"
"bit-objout git@bitbucket.org:objout/cs.git"
)

for remote in "${remotes[@]}"; do
  read shortname addr < <(echo "$remote" | awk -F' ' '{print $1, $2}' -)
  git remote | grep $shortname &> /dev/null
  if [ $? -eq 0 ] ; then
    echo "Skip existed $shortname"
    continue
  fi
  git remote add "$shortname" "$addr"
done
