# check CASE EXPECTED A H
check() {
  local c=$1; shift
  local expected=$1; shift
  local got
  local number='^[+-]?([0-9]+\.?[0-9]*|\.[0-9]+)([eE][+-]?[0-9]+)?$'
  got=$(triangle_area "$@")
  if [[ $got == "$expected" ]]; then
    return 0
  fi
  if ! [[ $got =~ $number ]] || ! gawk -v r="$got" -v e="$expected" 'BEGIN {
    d = r - e
    if (d < 0) d = -d
    m = e + 0
    if (m < 0) m = -m
    if (d <= 1e-06 + 1e-7 * m) exit 0
    exit 1
  }'; then
    printf 'case %s: triangle_area %s: got %q, expected %s\n' "$c" "$*" "$got" "$expected"
    exit 1
  fi
}
