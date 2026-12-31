# check CASE EXPECTED [STRING...]
check() {
  local c=$1; shift
  local expected=$1; shift
  local got
  # The final "x" keeps the trailing newlines of the output.
  got=$(concatenate "$@"; printf x)
  got=${got%x}
  if [[ "$got" != "$expected"$'\n' ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "$got" "$expected"$'\n'
    exit 1
  fi
}
