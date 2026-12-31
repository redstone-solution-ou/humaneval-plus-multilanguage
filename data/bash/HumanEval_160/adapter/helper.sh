# check CASE EXPECTED OPERATOR... OPERAND...
check() {
  local c=$1 expected=$2
  shift 2
  local got
  got=$(do_algebra "$@")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected"
    exit 1
  fi
}
