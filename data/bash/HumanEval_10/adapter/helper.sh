check() {
  local c=$1; shift
  local input=$1 expected=$2 actual
  # The sentinel keeps the trailing newlines that belong to the result.
  actual=$(make_palindrome "$input"; printf 'x')
  actual=${actual%x}
  actual=${actual%$'\n'}
  if [[ "$actual" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$actual" "$expected"
    exit 1
  fi
}
