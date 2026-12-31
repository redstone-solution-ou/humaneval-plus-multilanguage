# floats_close GOT [EXPECTED...]
# Succeeds if the words of GOT are numbers that match the EXPECTED numbers.
floats_close() {
  gawk -- 'BEGIN {
    n = split(ARGV[1], got, " ")
    if (n != ARGC - 2) exit 1
    for (i = 1; i <= n; i++) {
      if (got[i] !~ /^[-+]?([0-9]+\.?[0-9]*|\.[0-9]+)([eE][-+]?[0-9]+)?$/) exit 1
      e = ARGV[i + 1] + 0
      d = got[i] - e
      if (d < 0) d = -d
      if (e < 0) e = -e
      if (!(d <= 1e-06 + 1e-7 * e)) exit 1
    }
    exit 0
  }' "$@"
}

# check CASE [COEFFICIENT...] -- [EXPECTED...]
check() {
  local c=$1; shift
  local -a xs=()
  while (( $# > 0 )) && [[ $1 != -- ]]; do
    xs+=("$1")
    shift
  done
  shift
  local got status
  got=$(derivative "${xs[@]}")
  status=$?
  if (( status != 0 )); then
    echo "case $c: derivative ${xs[*]}: exit status $status, got [$got], expected [$*]"
    exit 1
  fi
  if ! floats_close "$got" "$@"; then
    echo "case $c: derivative ${xs[*]}: got [$got], expected [$*]"
    exit 1
  fi
}
