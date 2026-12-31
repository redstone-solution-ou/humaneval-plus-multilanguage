# Succeeds if RESULT is a number close enough to EXPECTED.
float_close() {
  local re='^[+-]?([0-9]+\.?[0-9]*|\.[0-9]+)([eE][+-]?[0-9]+)?$'
  [[ $1 =~ $re ]] || return 1
  gawk 'BEGIN {
    r = ARGV[1] + 0; e = ARGV[2] + 0
    d = r - e; if (d < 0) d = -d
    a = e < 0 ? -e : e
    exit !(d <= 1e-06 + 1e-7 * a)
  }' "$1" "$2"
}

# Usage: check CASE NUMBER EXPECTED
check() {
  local c=$1; shift
  local number=$1 expected=$2 result
  result=$(truncate_number "$number")
  if ! float_close "$result" "$expected"; then
    printf 'case %s: truncate_number %s: got "%s", expected "%s"\n' \
      "$c" "$number" "$result" "$expected"
    exit 1
  fi
}
