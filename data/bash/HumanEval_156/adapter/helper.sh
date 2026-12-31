# check CASE NUMBER EXPECTED
check() {
  local c=$1; shift
  local number=$1 expected=$2 actual status
  actual=$(int_to_mini_roman "$number")
  status=$?
  if (( status != 0 )); then
    printf 'case %s: int_to_mini_roman %s: exit status %s, got %q, expected %q\n' \
      "$c" "$number" "$status" "$actual" "$expected"
    exit 1
  fi
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: int_to_mini_roman %s: got %q, expected %q\n' \
      "$c" "$number" "$actual" "$expected"
    exit 1
  fi
}
