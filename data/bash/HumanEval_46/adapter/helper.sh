# check CASE N EXPECTED
check() {
  local c=$1; shift
  local n=$1 expected=$2 got
  got=$(fib4 "$n")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: fib4 %s: got %q, expected %q\n' "$c" "$n" "$got" "$expected"
    exit 1
  fi
}
