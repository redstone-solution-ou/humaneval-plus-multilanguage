# Usage: check CASE [expected...] -- [x...]
check() {
  local c=$1; shift
  local -a want=() got=()
  while [[ $1 != -- ]]; do
    want+=("$1")
    shift
  done
  shift
  mapfile -t got < <(unique_digits "$@")
  if [[ "${got[*]@Q}" != "${want[*]@Q}" ]]; then
    echo "case $c: got (${got[*]@Q}), expected (${want[*]@Q})"
    exit 1
  fi
}
