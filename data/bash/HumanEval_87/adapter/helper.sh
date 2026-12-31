# check N [EXPECTED_LINE...] -- [ROW...] X
check() {
  local c=$1; shift
  local want got status
  local -a lines=()
  while [[ $1 != -- ]]; do
    lines+=("$1")
    shift
  done
  shift
  want=$(printf '%s\n' "${lines[@]}")
  got=$(get_row "$@")
  status=$?
  if ((status != 0)); then
    printf 'case %s: got exit status %d with output %q, expected status 0 with output %q\n' "$c" "$status" "$got" "$want"
    exit 1
  fi
  if [[ "$got" != "$want" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$want"
    exit 1
  fi
}
