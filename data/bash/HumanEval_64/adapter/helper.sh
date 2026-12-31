# check CASE WORD EXPECTED
check() {
  local c=$1; shift
  local word=$1 expected=$2 got
  got=$(vowels_count "$word")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected"
    exit 1
  fi
}
