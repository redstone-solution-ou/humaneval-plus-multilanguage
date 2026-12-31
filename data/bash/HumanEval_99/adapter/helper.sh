# check CASE VALUE EXPECTED
check() {
  local c=$1; shift
  local value=$1 expected=$2 got
  got=$(closest_integer "$value")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: closest_integer %q: got %q, expected %q\n' \
      "$c" "$value" "$got" "$expected"
    exit 1
  fi
}
