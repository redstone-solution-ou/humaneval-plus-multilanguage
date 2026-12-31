# check CASE COUNT EXPECTED... ARG...
# COUNT is the number of expected lines; the words after them are the arguments.
check() {
  local c=$1; shift
  local count=$1; shift
  local -a want=("${@:1:count}") got=()
  shift "$count"
  mapfile -t got < <(by_length "$@")
  if [[ ${#got[@]} -ne ${#want[@]} || "${got[*]@Q}" != "${want[*]@Q}" ]]; then
    printf 'case %s: got (%s), expected (%s)\n' "$c" "${got[*]@Q}" "${want[*]@Q}"
    exit 1
  fi
}
