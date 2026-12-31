check() {
  local c=$1; shift
  local string=$1 expected=$2 result
  result=$(count_distinct_characters "$string")
  if [[ "$result" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$result" "$expected"
    exit 1
  fi
}
