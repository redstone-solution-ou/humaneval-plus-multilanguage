# check CASE EXPECTED INTEGER...
check() {
  local c=$1; shift
  local expected=$1; shift
  local actual
  actual=$(skjkasdkd "$@")
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$actual" "$expected"
    exit 1
  fi
}
