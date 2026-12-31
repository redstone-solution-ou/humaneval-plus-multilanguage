# check CASE N X Y EXPECTED
check() {
  local c=$1; shift
  local n=$1 x=$2 y=$3 expected=$4 actual
  actual=$(x_or_y "$n" "$x" "$y")
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: x_or_y %s %s %s: got %q, expected %q\n' \
      "$c" "$n" "$x" "$y" "$actual" "$expected"
    exit 1
  fi
}
