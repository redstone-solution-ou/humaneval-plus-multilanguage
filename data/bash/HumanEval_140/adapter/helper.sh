# check CASE TEXT EXPECTED
check() {
  local c=$1; shift
  local text=$1 expected=$2 got
  # The sentinel "x" keeps the trailing newlines of the output.
  got=$(fix_spaces "$text"; printf x)
  got=${got%x}
  if [[ "$got" != "$expected"$'\n' ]]; then
    printf 'case %s: got output %q, expected %q\n' "$c" "$got" "$expected"$'\n'
    exit 1
  fi
}
