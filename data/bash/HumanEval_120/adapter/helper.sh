# check CASE EXPECTED K N...
# EXPECTED is one word: the expected numbers, separated by single spaces.
check() {
  local c=$1; shift
  local expected=${1// /$'\n'}; shift
  local got status
  got=$(maximum "$@")
  status=$?
  if (( status != 0 )); then
    printf 'case %s: exit status %s, got %q, expected %q\n' "$c" "$status" "$got" "$expected"
    exit 1
  fi
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected"
    exit 1
  fi
}
