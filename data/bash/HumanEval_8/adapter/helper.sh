# check CASE SUM PRODUCT [INTEGER...]
check() {
  local c=$1; shift
  local want="$1 $2"; shift 2
  local got
  got=$(sum_product "$@")
  if [[ "$got" != "$want" ]]; then
    printf 'case %s: got "%s", expected "%s"\n' "$c" "$got" "$want"
    exit 1
  fi
}
