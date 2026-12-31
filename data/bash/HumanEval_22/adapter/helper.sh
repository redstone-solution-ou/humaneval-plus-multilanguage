# check CASE [EXPECTED...] -- [VALUE...]
check() {
  local c=$1; shift
  local -a want=()
  while (( $# > 0 )) && [[ $1 != -- ]]; do
    want+=("$1")
    shift
  done
  shift
  local expected='' result
  if (( ${#want[@]} > 0 )); then
    expected=$(printf '%s\n' "${want[@]}")
  fi
  result=$(filter_integers "$@")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$result" "$expected"
    exit 1
  fi
}
