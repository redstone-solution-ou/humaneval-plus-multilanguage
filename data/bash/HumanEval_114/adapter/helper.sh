# check CASE EXPECTED NUM...
check() {
  local c=$1; shift
  local expected=$1; shift
  local result
  result=$(min_sub_array_sum "$@")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$result" "$expected"
    exit 1
  fi
}
