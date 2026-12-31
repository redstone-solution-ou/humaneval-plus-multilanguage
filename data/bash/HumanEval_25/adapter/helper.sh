# check CASE N [FACTOR...]
check() {
  local c=$1; shift
  local n=$1; shift
  local got want
  got=$(factorize "$n")
  printf -v want '%s\n' "$@"
  want=${want%$'\n'}
  if [[ "$got" != "$want" ]]; then
    printf 'case %s: factorize %s: got %s, expected %s\n' "$c" "$n" "${got@Q}" "${want@Q}"
    exit 1
  fi
}
