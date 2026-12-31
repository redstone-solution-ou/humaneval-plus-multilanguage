# check CASE N [EXPECTED_PRIME...]
check() {
  local c=$1 n=$2
  shift 2
  local got want=""
  got=$(count_up_to "$n")
  if (($# > 0)); then
    want=$(printf '%s\n' "$@")
  fi
  if [[ "$got" != "$want" ]]; then
    printf 'case %s: count_up_to %s: got [%s], expected [%s]\n' \
      "$c" "$n" "${got//$'\n'/ }" "${want//$'\n'/ }"
    exit 1
  fi
}
