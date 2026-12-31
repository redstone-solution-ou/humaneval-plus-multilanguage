# check CASE EXPECTED [INTEGER...]
check() {
  local c=$1 expected=$2 got
  shift 2
  got=$(count_nums "$@")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected"
    exit 1
  fi
}
