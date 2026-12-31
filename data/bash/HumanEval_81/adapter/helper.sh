# check N GPA... -- GRADE...
check() {
  local c=$1; shift
  local -a args=() want=() got=()
  while (( $# > 0 )) && [[ $1 != -- ]]; do
    args+=("$1")
    shift
  done
  shift
  want=("$@")
  mapfile -t got < <(numerical_letter_grade "${args[@]}")
  local ok=1 i
  if (( ${#got[@]} != ${#want[@]} )); then
    ok=0
  else
    for i in "${!want[@]}"; do
      if [[ "${got[i]}" != "${want[i]}" ]]; then
        ok=0
        break
      fi
    done
  fi
  if (( ! ok )); then
    printf 'case %s: got (%s), expected (%s)\n' "$c" "${got[*]@Q}" "${want[*]@Q}"
    exit 1
  fi
}
