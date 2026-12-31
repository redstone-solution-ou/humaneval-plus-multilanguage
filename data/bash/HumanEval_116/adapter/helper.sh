# check CASE EXPECTED [INTEGER...]
# EXPECTED is one word: the expected integers, separated by single spaces.
check() {
  local c=$1; shift
  local expected=$1; shift
  local got status
  got=$(sort_array "$@")
  status=$?
  if (( status != 0 )); then
    printf 'case %s: exit status %d, got [%s], expected [%s]\n' "$c" "$status" "$got" "$expected"
    exit 1
  fi
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got [%s], expected [%s]\n' "$c" "$got" "$expected"
    exit 1
  fi
}
