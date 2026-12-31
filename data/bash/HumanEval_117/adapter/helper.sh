# check CASE S N [EXPECTED_WORD...]
check() {
  local c=$1; shift
  local s=$1 n=$2; shift 2
  local -a want=("$@") got=()
  local out status i ok=1

  # The trailing "x<status>" keeps the final newlines and the exit status.
  out=$(select_words "$s" "$n"; printf 'x%d' "$?")
  status=${out##*x}
  out=${out%x*}
  mapfile -t got < <(printf '%s' "$out")

  if [[ $status != 0 || ${#got[@]} -ne ${#want[@]} ]]; then
    ok=0
  else
    for i in "${!want[@]}"; do
      if [[ "${got[i]}" != "${want[i]}" ]]; then
        ok=0
        break
      fi
    done
  fi

  if [[ $ok -eq 0 ]]; then
    printf 'case %s: got (%s) with exit status %s, expected (%s) with exit status 0\n' \
      "$c" "${got[*]@Q}" "$status" "${want[*]@Q}"
    exit 1
  fi
}
