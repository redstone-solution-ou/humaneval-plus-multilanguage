# check CASE [EXPECTED_ITEM...] -- [NODE...]
check() {
  local c=$1; shift
  local expected='' actual
  while [[ $1 != -- ]]; do
    expected+="${expected:+ }$1"
    shift
  done
  shift
  actual=$(pluck "$@")
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: got [%s], expected [%s]\n' "$c" "$actual" "$expected" >&2
    exit 1
  fi
}
