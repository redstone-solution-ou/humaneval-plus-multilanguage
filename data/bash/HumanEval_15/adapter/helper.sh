# check CASE N EXPECTED
check() {
  local c=$1; shift
  local n=$1 expected=$2 actual
  actual=$(string_sequence "$n")
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: string_sequence %s: got %q, expected %q\n' \
      "$c" "$n" "$actual" "$expected"
    exit 1
  fi
}
