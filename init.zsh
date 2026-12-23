((${+commands[starship]})) && () {

  local command=${commands[starship]}

  # mise: prefer the global version over one pinned for the current directory
  local MATCH MBEGIN MEND
  local -a match mbegin mend
  if [[ $command =~ '^(.*/installs/[^/]+)/([^/]+)(/.*)$' ]]; then
    local tooldir=$match[1] version=$match[2] rest=$match[3]
    # some tools repeat the version number further down the path
    local from=${${:-$tooldir/$version}:A:t} to=${${:-$tooldir/global}:A:t}
    local global=$tooldir/global${rest//$from/$to}
    [[ -x $global ]] && command=$global
  fi

  # Writes the output of a command to a file if the binary changed since the last
  # run. A failed or empty run keeps the previous file.
  zmodload -F zsh/stat b:zstat
  local moddir=$1
  __zim_starship_generate() {
    local target=$1
    shift
    local stampfile=$moddir/.${target:t}.stamp tmpfile=$moddir/.${target:t}.tmp.$$
    local stamp="${command:A} $(zstat +mtime ${command:A})"
    [[ -s $target && -r $stampfile && "$(<$stampfile)" == "$stamp" ]] && return 1
    if "$@" >|$tmpfile && [[ -s $tmpfile ]]; then
      command mv -f $tmpfile $target && print -r -- $stamp >|$stampfile
    else
      command rm -f $tmpfile
      return 1
    fi
  }

  # generating init file
  local initfile=$moddir/starship-init.zsh
  if __zim_starship_generate $initfile $command init zsh --print-full-init; then
    zcompile -UR $initfile
  fi

  # generating completions
  local compfile=$moddir/functions/_starship
  if __zim_starship_generate $compfile $command completions zsh; then
    print -u2 -PR "* Detected a new version 'starship'. Regenerated completions."
  fi

  [[ -r $initfile ]] && source $initfile

  unfunction __zim_starship_generate
} ${0:h}
