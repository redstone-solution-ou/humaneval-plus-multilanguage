# check CASE DECIMAL EXPECTED
check() {
  local c=$1; shift
  local decimal=$1 expected=$2 got
  got=$(decimal_to_binary "$decimal")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: decimal_to_binary %s: got %q, expected %q\n' "$c" "$decimal" "$got" "$expected"
    exit 1
  fi
}
