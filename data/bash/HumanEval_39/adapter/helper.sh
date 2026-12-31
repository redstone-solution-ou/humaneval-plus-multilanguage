# Usage: check CASE EXPECTED N
check() {
  local c=$1; shift
  local expected=$1; shift
  local result
  result=$(prime_fib "$@")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$result" "$expected"
    exit 1
  fi
}
