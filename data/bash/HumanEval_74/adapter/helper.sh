# check CASE NARGS ARG... EXPECTED_ITEM...
# Calls total_match with the NARGS words ARG..., and compares the NUL-terminated
# items that it prints with the expected items.
check() {
  local c=$1; shift
  local nargs=$1; shift
  local -a args=("${@:1:nargs}") want=("${@:nargs+1}") got=()
  local i ok=1
  mapfile -d '' -t got < <(total_match "${args[@]}")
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
