# check CASE COUNT ARG... EXPECTED_LINE...
# COUNT is the number of arguments of odd_count; the other words are the
# expected lines of the output.
check() {
  local c=$1; shift
  local n=$1; shift
  local -a args=("${@:1:n}") want=("${@:n+1}") got=()
  local i ok=1
  mapfile -t got < <(odd_count "${args[@]}")
  if (( ${#got[@]} != ${#want[@]} )); then
    ok=0
  else
    for (( i = 0; i < ${#want[@]}; i++ )); do
      if [[ "${got[i]}" != "${want[i]}" ]]; then
        ok=0
        break
      fi
    done
  fi
  if (( ! ok )); then
    echo "case $c: got (${got[*]@Q}), expected (${want[*]@Q})"
    exit 1
  fi
}
