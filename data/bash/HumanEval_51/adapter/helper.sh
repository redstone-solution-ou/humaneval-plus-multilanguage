# check CASE TEXT EXPECTED
check() {
  local c=$1; shift
  local text=$1 expected=$2 got
  # The sentinel "x" protects the trailing newlines from the command substitution.
  got=$(remove_vowels "$text"; printf 'x')
  got=${got%x}
  if [[ "$got" != "$expected"$'\n' ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected"$'\n' >&2
    exit 1
  fi
}
