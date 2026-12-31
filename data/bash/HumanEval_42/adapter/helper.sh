# Succeeds when two space-separated lists of numbers are equal within the tolerance.
floats_close() {
  got=$1 want=$2 gawk 'BEGIN {
    n = split(ENVIRON["got"], g, " ")
    m = split(ENVIRON["want"], w, " ")
    if (n != m) exit 1
    for (i = 1; i <= m; i++) {
      if (g[i] !~ /^[-+]?([0-9]+\.?[0-9]*|\.[0-9]+)([eE][-+]?[0-9]+)?$/) exit 1
      e = w[i] + 0
      d = g[i] - e
      if (d < 0) d = -d
      if (e < 0) e = -e
      if (d > 1e-06 + 1e-7 * e) exit 1
    }
    exit 0
  }'
}

# Usage: check CASE int|float [ARG...] -- [EXPECTED...]
check() {
  local c=$1; shift
  local kind=$1; shift
  local IFS=' '
  local -a args=()
  while (( $# > 0 )) && [[ $1 != -- ]]; do
    args+=("$1")
    shift
  done
  shift
  local want="$*" got
  got=$(incr_list "${args[@]}")
  if [[ $got == "$want" ]]; then
    return 0
  fi
  if [[ $kind == float ]] && floats_close "$got" "$want"; then
    return 0
  fi
  echo "case $c: got [$got], expected [$want]"
  exit 1
}
