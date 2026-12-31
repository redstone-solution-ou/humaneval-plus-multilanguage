# check CASE EXPECTED NUM...
check() {
  local c=$1; shift
  local expected=$1; shift
  local got
  local number='^[-+]?([0-9]+\.?[0-9]*|\.[0-9]+)([eE][-+]?[0-9]+)?$'
  got=$(median "$@")
  if ! [[ $got =~ $number ]] || ! gawk -v g="$got" -v e="$expected" 'BEGIN {
      g += 0; e += 0
      d = g - e; if (d < 0) d = -d
      m = e < 0 ? -e : e
      exit !(d <= 1e-06 + 1e-7 * m)
    }'; then
    printf 'case %s: got %q, expected %s\n' "$c" "$got" "$expected"
    exit 1
  fi
}
