# check CASE [NUM...] -- [EXPECTED...]
check() {
  local c=$1; shift
  local -a args=()
  local got want
  while (($# > 0)) && [[ $1 != -- ]]; do
    args+=("$1")
    shift
  done
  shift
  want=$(printf '%s\n' "$@")
  got=$(order_by_points "${args[@]}")
  if [[ "$got" != "$want" ]]; then
    printf 'case %s: got [%s], expected [%s]\n' "$c" "${got//$'\n'/ }" "${want//$'\n'/ }"
    exit 1
  fi
}
