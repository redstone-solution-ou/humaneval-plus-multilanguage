# check CASE TEXT [LETTER COUNT]...
check() {
  local c=$1; shift
  local text=$1; shift
  local got status want=''
  got=$(histogram "$text")
  status=$?
  if (( $# > 0 )); then
    want=$(printf '%s %s\n' "$@" | LC_ALL=C sort)
  fi
  got=$(printf '%s\n' "$got" | LC_ALL=C sort)
  if (( status != 0 )); then
    printf 'case %s: exit status %s, got %q, expected %q\n' "$c" "$status" "$got" "$want"
    exit 1
  fi
  if [[ "$got" != "$want" ]]; then
    printf 'case %s: got %q, expected %q (sorted lines)\n' "$c" "$got" "$want"
    exit 1
  fi
}
