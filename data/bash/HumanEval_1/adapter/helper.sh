# check CASE PAREN_STRING [EXPECTED_GROUP...]
check() {
  local c=$1 input=$2
  shift 2
  local -a want=("$@") got=()
  mapfile -t got < <(separate_paren_groups "$input")
  if [[ ${#got[@]} -ne ${#want[@]} || "${got[*]@Q}" != "${want[*]@Q}" ]]; then
    printf 'case %s: got (%s), expected (%s)\n' "$c" "${got[*]@Q}" "${want[*]@Q}"
    exit 1
  fi
}
