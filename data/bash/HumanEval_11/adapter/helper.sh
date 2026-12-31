# check CASE A B EXPECTED
check() {
  local c=$1; shift
  local expected=$3 got status
  got=$(string_xor "$1" "$2")
  status=$?
  if (( status != 0 )); then
    printf 'case %s: exit status %d, got %q, expected %q\n' "$c" "$status" "$got" "$expected" >&2
    exit 1
  fi
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected" >&2
    exit 1
  fi
}
