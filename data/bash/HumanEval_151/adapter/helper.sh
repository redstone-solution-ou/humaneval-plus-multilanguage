# check CASE EXPECTED [number...]
check() {
  local c=$1; shift
  local expected=$1; shift
  local result
  result=$(double_the_difference "$@")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$result" "$expected"
    exit 1
  fi
}
