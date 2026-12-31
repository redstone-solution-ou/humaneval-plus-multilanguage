# check CASE EXPECTED CLASS_NAME EXTENSION...
check() {
  local c=$1; shift
  local expected=$1; shift
  local got
  # The sentinel keeps the trailing newlines of the output.
  got=$(strongest_extension "$@"; printf x)
  got=${got%x}
  # One final newline ends the output line and is not part of the result.
  if [[ "$got" != "$expected" && "$got" != "$expected"$'\n' ]]; then
    printf 'case %s: got %q, expected %q\n' "$c" "${got%$'\n'}" "$expected"
    exit 1
  fi
}
