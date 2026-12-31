# Usage: check CASE DELIMITER [NUMBER...] -- [EXPECTED...]
check() {
  local c=$1; shift
  local -a args=()
  while (( $# > 0 )) && [[ $1 != -- ]]; do
    args+=("$1")
    shift
  done
  shift
  local expected='' actual status
  if (( $# > 0 )); then
    expected=$(printf '%s\n' "$@")
  fi
  actual=$(intersperse "${args[@]}")
  status=$?
  if (( status != 0 )); then
    printf 'case %s: exit status %s, got [%s], expected [%s]\n' \
      "$c" "$status" "${actual//$'\n'/ }" "${expected//$'\n'/ }"
    exit 1
  fi
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: got [%s], expected [%s]\n' \
      "$c" "${actual//$'\n'/ }" "${expected//$'\n'/ }"
    exit 1
  fi
}
