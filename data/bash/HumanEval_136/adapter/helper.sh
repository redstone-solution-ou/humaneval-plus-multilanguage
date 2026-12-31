# check CASE EXPECTED_A EXPECTED_B [INTEGER...]
check() {
  local c=$1; shift
  local expected="$1 $2"; shift 2
  local got
  got=$(largest_smallest_integers "$@")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected"
    exit 1
  fi
}
