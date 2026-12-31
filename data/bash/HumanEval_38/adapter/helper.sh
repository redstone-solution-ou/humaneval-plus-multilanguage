# check CASE STRING EXPECTED
check() {
  local c=$1; shift
  local input=$1 expected=$2 actual
  # The sentinel keeps the trailing newlines of the result; only the
  # newline that ends the output is removed.
  actual=$(decode_cyclic "$input"; printf 'x')
  actual=${actual%x}
  actual=${actual%$'\n'}
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: decode_cyclic returned %q, expected %q\n' "$c" "$actual" "$expected"
    exit 1
  fi
}
