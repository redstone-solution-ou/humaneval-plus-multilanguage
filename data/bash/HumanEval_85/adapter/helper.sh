# check CASE EXPECTED INT...
check() {
  local c=$1; shift
  local expected=$1; shift
  local result
  result=$(add "$@")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$result" "$expected" >&2
    exit 1
  fi
}
