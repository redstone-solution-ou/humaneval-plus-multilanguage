# check CASE EXPECTED [NUM...]
check() {
  local c=$1; shift
  local expected=$1; shift
  local got
  got=$(special_filter "$@")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected" >&2
    exit 1
  fi
}
