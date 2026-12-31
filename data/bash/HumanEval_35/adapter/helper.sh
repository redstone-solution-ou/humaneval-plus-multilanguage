# Usage: float_close RESULT EXPECTED
# Succeeds if RESULT is a number within the tolerance of EXPECTED.
float_close() {
  gawk '
    function abs(x) { return x < 0 ? -x : x }
    BEGIN {
      if (ARGV[1] !~ /^[-+]?([0-9]+\.?[0-9]*|\.[0-9]+)([eE][-+]?[0-9]+)?$/) exit 1
      r = ARGV[1] + 0
      e = ARGV[2] + 0
      exit !(abs(r - e) <= 1e-06 + 1e-7 * abs(e))
    }
  ' "$1" "$2"
}

# Usage: check CASE EXPECTED NUMBER...
check() {
  local c=$1; shift
  local expected=$1; shift
  local result
  result=$(max_element "$@")
  if ! float_close "$result" "$expected"; then
    printf 'case %s: got %q, expected %s\n' "$c" "$result" "$expected"
    exit 1
  fi
}
