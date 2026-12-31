# Usage: check CASE [ARG...] -- [EXPECTED...]
check() {
  local c=$1; shift
  local -a input=() got=()
  local out status
  while (($# > 0)) && [[ $1 != -- ]]; do
    input+=("$1")
    shift
  done
  shift
  local -a want=("$@")

  out=$(sort_even "${input[@]}")
  status=$?
  if ((status != 0)); then
    echo "case $c: exit status $status, got [$out], expected [${want[*]}]"
    exit 1
  fi

  IFS=$' \t\n' read -r -d '' -a got <<< "$out"
  if ((${#got[@]} != ${#want[@]})) || ! same_floats "${want[@]}" "${got[@]}"; then
    echo "case $c: got [${got[*]}], expected [${want[*]}]"
    exit 1
  fi
}

# Usage: same_floats WANT... GOT...   (two lists of the same length)
same_floats() {
  gawk -- '
    function abs(x) { return x < 0 ? -x : x }
    BEGIN {
      n = (ARGC - 1) / 2
      for (i = 1; i <= n; i++) {
        w = ARGV[i]
        g = ARGV[n + i]
        if (g !~ /^[-+]?([0-9]+\.?[0-9]*|\.[0-9]+)([eE][-+]?[0-9]+)?$/) exit 1
        w += 0
        g += 0
        if (!(abs(g - w) <= 1e-06 + 1e-7 * abs(w))) exit 1
      }
      exit 0
    }' "$@"
}
