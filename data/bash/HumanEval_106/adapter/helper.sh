# check CASE N [EXPECTED...]
check() {
  local c=$1; shift
  local n=$1; shift
  local got want
  got=$(f "$n")
  want=$(printf '%s\n' "$@")
  if [[ "$got" != "$want" ]]; then
    printf 'case %s: f %s: got %q, expected %q\n' "$c" "$n" "$got" "$want"
    exit 1
  fi
}
