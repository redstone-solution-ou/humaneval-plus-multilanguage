# check CASE EXPECTED [INTEGER...]
# EXPECTED is the empty string when the function must print nothing.
check() {
  local c=$1; shift
  local expected=$1; shift
  local got status
  got=$(prod_signs "$@")
  status=$?
  if (( status != 0 )); then
    printf 'case %s: got exit status %s with output [%s], expected [%s]\n' "$c" "$status" "$got" "$expected"
    exit 1
  fi
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got [%s], expected [%s]\n' "$c" "$got" "$expected"
    exit 1
  fi
}
