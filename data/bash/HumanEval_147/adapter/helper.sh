# check CASE N EXPECTED
check() {
  local c=$1; shift
  local n=$1 expected=$2 got
  got=$(get_max_triples "$n")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: get_max_triples %s: got %q, expected %q\n' "$c" "$n" "$got" "$expected"
    exit 1
  fi
}
