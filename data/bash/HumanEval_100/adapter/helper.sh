# check CASE N EXPECTED...
check() {
  local c=$1; shift
  local n=$1; shift
  local expected got
  expected=$(printf '%s\n' "$@")
  got=$(make_a_pile "$n")
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: make_a_pile %s: got %s, expected %s\n' \
      "$c" "$n" "${got@Q}" "${expected@Q}"
    exit 1
  fi
}
