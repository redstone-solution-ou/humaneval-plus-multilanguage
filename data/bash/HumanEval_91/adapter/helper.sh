# check CASE TEXT EXPECTED
check() {
  local c=$1; shift
  local text=$1 expected=$2 result
  result=$(is_bored "$text")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$result" "$expected"
    exit 1
  fi
}
