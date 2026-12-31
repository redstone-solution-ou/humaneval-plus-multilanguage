# check CASE STATUS EXPECTED [STRING...]
# STATUS is 0 when a string is expected, and 1 when no result is expected
# (EXPECTED is then empty, and the output must be empty).
check() {
  local c=$1; shift
  local want_status=$1 want=$2; shift 2
  local got status
  if (( want_status == 0 )); then
    want+=$'\n'
  fi
  # The final "x" keeps the trailing newlines of the output.
  got=$(longest "$@"; rc=$?; printf x; exit "$rc")
  status=$?
  got=${got%x}
  if [[ "$got" != "$want" ]] || (( status != want_status )); then
    printf 'case %s: got output %q with status %d, expected output %q with status %d\n' \
      "$c" "$got" "$status" "$want" "$want_status"
    exit 1
  fi
}
