#!/usr/bin/env zsh
# Smoke test of the module: is the starship prompt set up, and does completion work?
# It runs a real interactive zsh in a pseudo terminal. It does not depend on starship's
# default prompt or on its full list of commands.
#
# usage: mise exec -- zsh -f test/smoke.zsh

emulate -R zsh
zmodload zsh/zpty

local module=${0:A:h:h}
local tmp=$(mktemp -d)
local output=

cleanup() {
  zpty -d shell 2>/dev/null
  command rm -rf $tmp
}
fail() {
  print -u2 -r -- "FAIL: $1"
  print -u2 -r -- "shell output: ${(V)output}"
  cleanup
  exit 1
}

# Reads the shell output until the condition holds, for at most 10 seconds.
wait_for() {
  local chunk
  repeat 100; do
    while zpty -r -t shell chunk; do output+=$chunk; done
    eval $1 && return 0
    sleep 0.1
  done
  return 1
}

(($+commands[starship])) || fail 'starship is not on PATH'

# The static zsh that mise installs does not find its own functions, such as compinit.
local -a zsh_functions=(${commands[zsh]:A:h:h}/share/zsh/*/functions(N/))

# Work on a copy, so the test starts without cached files and leaves the repository clean.
command cp -r $module/init.zsh $module/functions $tmp/
command rm -f $tmp/functions/_*(N)

print -r -- 'add_newline = false
format = "SMOKE>"' >$tmp/starship.toml

# The order is the one zimfw uses: fpath, module, compinit.
print -r -- "fpath=($tmp/functions $zsh_functions \$fpath)
source $tmp/init.zsh
autoload -Uz compinit && compinit -u -d $tmp/.zcompdump
dump_buffer() { print -r -- \$BUFFER >$tmp/buffer }
zle -N dump_buffer
bindkey '^X^B' dump_buffer" >$tmp/.zshrc

zpty -b shell "env HOME=$tmp ZDOTDIR=$tmp STARSHIP_CONFIG=$tmp/starship.toml STARSHIP_CACHE=$tmp TERM=xterm zsh -d -i"

# prompt: the shell shows the prompt from our starship config
wait_for '[[ $output == *"SMOKE>"* ]]' || fail 'the starship prompt is not set up'
print 'ok - starship prompt is set up'

# completion: a Tab press completes one well-known subcommand
zpty -w -n shell $'starship conf\t\C-x\C-b'
wait_for "[[ -s $tmp/buffer ]]" || fail 'the shell did not answer after Tab'
[[ $(<$tmp/buffer) == 'starship config ' ]] || fail "Tab completed to '$(<$tmp/buffer)'"
print 'ok - starship completion works'

cleanup
