# same_number GOT EXPECTED: an integer must match exactly, a float within the tolerance.
same_number() {
  local number='^[-+]?([0-9]+\.?[0-9]*|\.[0-9]+)([eE][-+]?[0-9]+)?$'
  [[ $1 == "$2" ]] && return 0
  [[ $2 =~ ^-?[0-9]+$ ]] && return 1
  [[ $1 =~ $number && $2 =~ $number ]] || return 1
  gawk -v r="$1" -v e="$2" 'BEGIN {
    r += 0; e += 0
    d = r - e; if (d < 0) d = -d
    a = e < 0 ? -e : e
    exit !(d <= 1e-06 + 1e-7 * a)
  }'
}

# check CASE [NUMBER...] -- [EXPECTED...]
check() {
  local c=$1; shift
  local -a args=() got=()
  local out i ok=1
  while [[ $# -gt 0 && $1 != -- ]]; do
    args+=("$1")
    shift
  done
  shift
  out=$(get_positive "${args[@]}")
  if [[ -n $out ]]; then
    mapfile -t got <<< "$out"
  fi
  local -a want=("$@")
  if (( ${#got[@]} != ${#want[@]} )); then
    ok=0
  else
    for i in "${!want[@]}"; do
      if ! same_number "${got[i]}" "${want[i]}"; then
        ok=0
        break
      fi
    done
  fi
  if (( ! ok )); then
    echo "case $c: got (${got[*]}), expected (${want[*]})"
    exit 1
  fi
}
