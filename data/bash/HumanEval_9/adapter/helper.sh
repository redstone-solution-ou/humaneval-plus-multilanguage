# Usage: check CASE [NUMBER...] -- [EXPECTED...]
check() {
  local c=$1; shift
  local IFS=' '
  local -a args=()
  while (( $# > 0 )) && [[ $1 != -- ]]; do
    args+=("$1")
    shift
  done
  shift
  local expected="$*" got status
  got=$(rolling_max "${args[@]}")
  status=$?
  if (( status != 0 )); then
    printf 'case %s: exit status %s, got [%s], expected [%s]\n' "$c" "$status" "$got" "$expected"
    exit 1
  fi
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got [%s], expected [%s]\n' "$c" "$got" "$expected"
    exit 1
  fi
}
