# check CASE STRING EXPECTED
check() {
  local c=$1; shift
  local s=$1 expected=$2 got
  got=$(count_upper "$s")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected"
    exit 1
  fi
}
