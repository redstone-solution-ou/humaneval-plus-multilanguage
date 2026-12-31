# check N TXT [LINE...]: the output of split_words TXT must be exactly the LINEs.
check() {
  local c=$1; shift
  local txt=$1; shift
  local -a want=("$@") got=()
  local status
  local out
  out=$(mktemp)
  ( split_words "$txt" ) > "$out"
  status=$?
  mapfile -t got < "$out"
  rm -f "$out"
  if (( status != 0 )); then
    printf 'case %s: exit status %s, got (%s), expected (%s)\n' \
      "$c" "$status" "${got[*]@Q}" "${want[*]@Q}"
    exit 1
  fi
  if [[ "${#got[@]}" != "${#want[@]}" || "${got[*]@Q}" != "${want[*]@Q}" ]]; then
    printf 'case %s: got (%s), expected (%s)\n' "$c" "${got[*]@Q}" "${want[*]@Q}"
    exit 1
  fi
}
