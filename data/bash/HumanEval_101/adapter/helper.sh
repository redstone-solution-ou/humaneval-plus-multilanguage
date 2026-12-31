# check CASE STRING [EXPECTED_WORD...]
check() {
  local c=$1 s=$2; shift 2
  local -a want=("$@") got=()
  local i ok=1
  mapfile -t got < <(words_string "$s")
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
    printf 'case %s: got (%s), expected (%s)\n' "$c" "${got[*]@Q}" "${want[*]@Q}"
    exit 1
  fi
}
