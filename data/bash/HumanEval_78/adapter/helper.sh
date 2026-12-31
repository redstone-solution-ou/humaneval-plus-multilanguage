# check CASE NUM EXPECTED
check() {
  local c=$1; shift
  local num=$1 expected=$2 result
  result=$(hex_key "$num")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: hex_key %q: got %q, expected %q\n' "$c" "$num" "$result" "$expected"
    exit 1
  fi
}
