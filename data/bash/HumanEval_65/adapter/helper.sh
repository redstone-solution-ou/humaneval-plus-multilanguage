# check CASE X SHIFT EXPECTED
check() {
  local c=$1; shift
  local x=$1 places=$2 expected=$3 got
  got=$(circular_shift "$x" "$places")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: circular_shift %s %s: got %q, expected %q\n' \
      "$c" "$x" "$places" "$got" "$expected"
    exit 1
  fi
}
