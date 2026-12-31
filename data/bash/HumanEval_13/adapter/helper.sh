# check CASE EXPECTED A B
check() {
  local c=$1; shift
  local expected=$1; shift
  local result
  result=$(greatest_common_divisor "$@")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$result" "$expected"
    exit 1
  fi
}
