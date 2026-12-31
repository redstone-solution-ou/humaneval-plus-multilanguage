# check CASE MESSAGE EXPECTED
check() {
  local c=$1; shift
  local message=$1 expected=$2 got
  # The sentinel keeps trailing newlines; only the final one is removed.
  got=$(encode "$message"; printf x)
  got=${got%x}
  got=${got%$'\n'}
  if [[ "$got" != "$expected" ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected"
    exit 1
  fi
}
