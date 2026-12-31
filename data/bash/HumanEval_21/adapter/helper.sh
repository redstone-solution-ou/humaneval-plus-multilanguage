# floats_close N: reads N expected numbers, then N actual numbers, one per line.
# Succeeds if each actual number is close to the expected one.
floats_close() {
  gawk -v n="$1" '
    function abs(v) { return v < 0 ? -v : v }
    NR <= n { want[NR] = $0 + 0; next }
    {
      if ($0 !~ /^[-+]?([0-9]+\.?[0-9]*|\.[0-9]+)([eE][-+]?[0-9]+)?$/) bad = 1
      else {
        w = want[NR - n]
        if (!(abs($0 - w) <= 1e-06 + 1e-7 * abs(w))) bad = 1
      }
    }
    END { exit (bad || NR != 2 * n) ? 1 : 0 }'
}

# check CASE NUMBER... -- EXPECTED...
check() {
  local c=$1; shift
  local -a args=() got=()
  while [[ $# -gt 0 && $1 != -- ]]; do
    args+=("$1")
    shift
  done
  shift
  mapfile -t got < <(rescale_to_unit "${args[@]}")
  if (( ${#got[@]} != $# )) ||
    ! printf '%s\n' "$@" "${got[@]}" | floats_close "$#"; then
    echo "case $c: got (${got[*]}), expected ($*)" >&2
    exit 1
  fi
}
