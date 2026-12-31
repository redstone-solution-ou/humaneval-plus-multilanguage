# check CASE STRING SUBSTRING EXPECTED
check() {
  local c=$1; shift
  local expected=$3 got
  got=$(how_many_times "$1" "$2")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected" >&2
    exit 1
  fi
}
