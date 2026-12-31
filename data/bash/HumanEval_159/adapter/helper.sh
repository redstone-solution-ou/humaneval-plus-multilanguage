# check CASE NUMBER NEED REMAINING EXPECTED
check() {
  local c=$1; shift
  local expected=$4 got
  got=$(eat "$1" "$2" "$3")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: eat %s %s %s: got %q, expected %q\n' \
      "$c" "$1" "$2" "$3" "$got" "$expected"
    exit 1
  fi
}
