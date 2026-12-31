# check CASE N EXPECTED
check() {
  local c=$1; shift
  local n=$1 expected=$2 result
  result=$(largest_prime_factor "$n")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: largest_prime_factor %s: got %q, expected %q\n' "$c" "$n" "$result" "$expected"
    exit 1
  fi
}
