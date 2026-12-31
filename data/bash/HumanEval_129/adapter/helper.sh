# check CASE EXPECTED ROW... K
check() {
  local c=$1; shift
  local expected=$1; shift
  local got
  got=$(min_path "$@")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got [%s], expected [%s]\n' "$c" "$got" "$expected"
    exit 1
  fi
}
