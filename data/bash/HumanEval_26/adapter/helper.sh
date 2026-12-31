# check CASE [EXPECTED...] -- [NUMBER...]
check() {
  local c=$1; shift
  local -a want=()
  while (( $# > 0 )) && [[ $1 != -- ]]; do
    want+=("$1")
    shift
  done
  shift
  local got status
  got=$(remove_duplicates "$@")
  status=$?
  local IFS=$'\n'
  local expected="${want[*]}"
  if (( status != 0 )); then
    printf 'case %s: got exit status %s with output [%s], expected [%s]\n' \
      "$c" "$status" "${got//$'\n'/ }" "${expected//$'\n'/ }"
    exit 1
  fi
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got [%s], expected [%s]\n' \
      "$c" "${got//$'\n'/ }" "${expected//$'\n'/ }"
    exit 1
  fi
}
