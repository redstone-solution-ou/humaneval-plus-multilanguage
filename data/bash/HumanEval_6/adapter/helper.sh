# check CASE PAREN_STRING [EXPECTED_DEPTH...]
check() {
  local c=$1; shift
  local input=$1; shift
  local -a want=("$@") got=()
  local IFS=' '
  local i ok=1
  mapfile -t got < <(unset IFS; parse_nested_parens "$input")
  if ((${#got[@]} != ${#want[@]})); then
    ok=0
  else
    for ((i = 0; i < ${#want[@]}; i++)); do
      if [[ "${got[i]}" != "${want[i]}" ]]; then
        ok=0
        break
      fi
    done
  fi
  if ((!ok)); then
    printf 'case %s: got (%s), expected (%s)\n' "$c" "${got[*]@Q}" "${want[*]@Q}"
    exit 1
  fi
}
