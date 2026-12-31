# check CASE N EXPECTED
check() {
  local c=$1; shift
  local n=$1 expected=$2 actual
  actual=$(sum_to_n "$n")
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: sum_to_n %s: got %q, expected %q\n' "$c" "$n" "$actual" "$expected"
    exit 1
  fi
}
