# check CASE EXPECTED [NUMBER...]
check() {
  local c=$1; shift
  local expected=$1; shift
  local got
  got=$(can_arrange "$@")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected"
    exit 1
  fi
}
