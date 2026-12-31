# check CASE EXPECTED INTEGER...
check() {
  local c=$1; shift
  local expected=$1; shift
  local result
  result=$(search "$@")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: search %s: got %q, expected %q\n' "$c" "$*" "$result" "$expected"
    exit 1
  fi
}
