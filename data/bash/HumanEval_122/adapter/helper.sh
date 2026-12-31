# Usage: check CASE EXPECTED K ELEMENT...
check() {
  local c=$1; shift
  local expected=$1; shift
  local result
  result=$(add_elements "$@")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: add_elements %s: got %q, expected %q\n' "$c" "$*" "$result" "$expected"
    exit 1
  fi
}
