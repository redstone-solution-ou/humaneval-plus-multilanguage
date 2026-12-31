# floats_close RESULT EXPECTED...: succeeds if RESULT holds exactly the expected
# numbers, separated by whitespace, each within the tolerance.
floats_close() {
  gawk -- 'BEGIN {
    n = split(ARGV[1], r, " ")
    if (n != ARGC - 2) exit 1
    for (i = 1; i <= n; i++) {
      if (r[i] !~ /^[-+]?([0-9]+\.?[0-9]*|\.[0-9]+)([eE][-+]?[0-9]+)?$/) exit 1
      e = ARGV[i + 1] + 0
      d = (r[i] + 0) - e
      if (d < 0) d = -d
      if (e < 0) e = -e
      if (!(d <= 1e-06 + 1e-7 * e)) exit 1
    }
    exit 0
  }' "$@"
}

# check CASE EXPECTED_SMALLER EXPECTED_LARGER NUMBER...
check() {
  local c=$1; shift
  local lo=$1 hi=$2; shift 2
  local result
  result=$(find_closest_elements "$@")
  if ! floats_close "$result" "$lo" "$hi"; then
    printf 'case %s: got %q, expected %q\n' "$c" "$result" "$lo $hi"
    exit 1
  fi
}
