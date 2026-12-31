# check CASE X Y EXPECTED
check() {
  local c=$1
  shift
  local x=$1 y=$2 expected=$3 got
  got=$(choose_num "$x" "$y")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: choose_num %s %s: got %q, expected %q\n' "$c" "$x" "$y" "$got" "$expected"
    exit 1
  fi
}
