# Usage: check CASE EXPECTED START1 END1 START2 END2
check() {
  local c=$1; shift
  local expected=$1; shift
  local actual
  actual=$(intersection "$@")
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: intersection %s: got %q, expected %q\n' "$c" "$*" "$actual" "$expected"
    exit 1
  fi
}
