# check CASE N EXPECTED
check() {
  local c=$1; shift
  local n=$1 expected=$2 got
  got=$(special_factorial "$n")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: special_factorial %s: got %s, expected %s\n' \
      "$c" "$n" "${got:-<empty>}" "$expected"
    exit 1
  fi
}
