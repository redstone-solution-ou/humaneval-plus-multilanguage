# check CASE [ITEM...] -- [EXPECTED...]
check() {
  local c=$1; shift
  local -a items=()
  while (( $# > 0 )) && [[ $1 != -- ]]; do
    items+=("$1")
    shift
  done
  shift
  local want got
  want=$(printf '%s\n' "$@")
  got=$(unique "${items[@]}")
  if [[ "$got" != "$want" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$want"
    exit 1
  fi
}
