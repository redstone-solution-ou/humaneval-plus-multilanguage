# check N PLANET1 PLANET2 [EXPECTED_PLANET...]
check() {
  local c=$1; shift
  local planet1=$1 planet2=$2; shift 2
  local -a want=("$@") got=()
  local out status
  # The sentinel "x" keeps the trailing newlines of the output.
  out=$(bf "$planet1" "$planet2"; s=$?; printf x; exit "$s")
  status=$?
  out=${out%x}
  if [[ -n $out ]]; then
    mapfile -t got < <(printf '%s' "$out")
  fi
  if (( status != 0 )); then
    echo "case $c: exit status $status, got (${got[*]@Q}), expected (${want[*]@Q}) with exit status 0"
    exit 1
  fi
  if (( ${#got[@]} != ${#want[@]} )) || [[ "${got[*]@Q}" != "${want[*]@Q}" ]]; then
    echo "case $c: got (${got[*]@Q}), expected (${want[*]@Q})"
    exit 1
  fi
}
