#!/bin/sh
CONFIG_DIR=~/.opencode
if [ -d $XDG_CONFIG_HOME/opencode ] ; then
  CONFIG_DIR=$XDG_CONFIG_HOME/opencode
fi

for s in $(find . -type f -name "SKILL.md") ; do
  skill=$(grep name: $s|cut -d ' ' -f 2)
  skilldir=$(dirname $s)
  rm -rf $CONFIG_DIR/skills/$skill
  mkdir -p $CONFIG_DIR/skills/$skill
  cp -rdp $skilldir/* $CONFIG_DIR/skills/$skill/
done

echo "Global OpenCode skills now present in $CONFIG_DIR/skills:"
ls -1 $CONFIG_DIR/skills | cat
