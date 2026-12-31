# check CASE EXPECTED CAPACITY [ROW...]
check() {
  local c=$1; shift
  local expected=$1; shift
  local got
  got=$(max_fill "$@")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected"
    exit 1
  fi
}
