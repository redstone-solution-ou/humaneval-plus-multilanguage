# check CASE STRING EXPECTED
check() {
  local c=$1; shift
  local string=$1 expected=$2 result
  result=$(strlen "$string")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: strlen %q: got %q, expected %q\n' "$c" "$string" "$result" "$expected"
    exit 1
  fi
}
